# Data for the screenshots on epd/measure/automatic_protocols.
#
# Runs inside the roqua dev app via `bin/rails runner`, on top of the demo org seed.
# Safe to run repeatedly: it resets its own dossiers each time.

require_relative "../../setup_helpers"

organization = Organization.find_by!(key: "demo")

# "Auto ROM" measures the client every 13 weeks, 3 times, and invites and reminds by
# e-mail. Its protocol also holds manual measurements and other automatic protocols,
# so the protocol card shows both kinds.
auto_protocol = organization.auto_protocols.find_by!(name: "Auto ROM")
auto_protocol.update!(active: true, hide_unless_subscribed: false)

# Invitations and reminders for automatic protocols are queued as Delayed::Jobs.
def notification_jobs(subscription_ids)
  Delayed::Job.where("handler LIKE ?", "%NotificationSendJob%").select do |job|
    subscription_ids.include?(job.payload_object.protocol_subscription_id)
  end
end

# Sends the invitations that are due now, instead of leaving them to the dev job
# worker. The job syncs the client's details from the EPD, which doesn't exist in dev
# and empties the name; running it here lets this script put the name back afterwards.
def send_due_notifications(subscription)
  notification_jobs([subscription.id]).select { _1.run_at <= Time.current }.each do |job|
    next unless Delayed::Job.where(id: job.id, locked_at: nil)
                            .update_all(locked_at: Time.current, locked_by: "docs screenshots") == 1
    job.payload_object.perform
    job.destroy
  end
end

# Stopping removes the lists that are still open; destroying the subscriptions after
# that leaves a dossier without any automatic protocol history.
def reset_subscriptions(dossier)
  dossier.protocol_subscriptions.each do |subscription|
    Protocols::Unsubscribe.run!(protocol_subscription: subscription) if subscription.active?
  end
  ScreenshotSetup.reset_dossier(dossier.organization, epd_id: dossier.epd_id)
  notification_jobs(dossier.protocol_subscriptions.ids).each(&:destroy)
  dossier.protocol_subscriptions.destroy_all
  Notification.where(id: dossier.notifications.ids).destroy_all
  dossier.reload
end

# The start form, for a client without a running subscription.
start_dossier = organization.dossiers.load_by_epd_id!("docs-automatic-protocols")
start_dossier = reset_subscriptions(start_dossier)

# A subscription that started 13 weeks ago: the first measurement was filled out, and
# today the second one was prepared and the invitation queued.
running_dossier = organization.dossiers.load_by_epd_id!("docs-automatic-protocols-lopend")
running_dossier = reset_subscriptions(running_dossier)
professional = organization.professionals.load_by_epd_id!(ScreenshotSetup::PROFESSIONAL_EPD_ID)

subscription = Protocols::Subscribe.run!(dossier: running_dossier, auto_protocol:,
                                         respondent: running_dossier.patient_respondent,
                                         started_by: professional,
                                         start_at: Time.zone.now.change(hour: 9))

# Whole days, so the clock time stays 9:00 across a daylight saving change.
interval_days = (auto_protocol.settings[:interval] / 1.day).to_i.days
started_at = subscription.start_at - interval_days
first_request = subscription.fill_out_requests.sole
first_request.responses.each do |response|
  response.update_columns(open_from: started_at, open_till: started_at + auto_protocol.settings[:expire_meas_instances_after].seconds,
                          created_at: started_at, completed_at: started_at + 2.days + 3.hours,
                          fill_out_task_id: nil)
end
first_request.update_columns(created_at: started_at)
subscription.update_columns(start_at: started_at, created_at: started_at, last_emitted: started_at,
                            last_run_at: started_at)
subscription.activities.update_all(created_at: started_at)
subscription.reload.prepare_for_date(Time.zone.today)
subscription.update_columns(last_run_at: Time.zone.today)
Timeline::RegenerateActivity.run!(subject: subscription)
send_due_notifications(subscription)

# Subscribing synced the client's details too.
running_dossier.reload.patient_respondent.update!(firstname: "Sanne", lastname: "Voorbeeld",
                                                  gender: "2", birthdate: Date.civil(1990, 3, 14))

ScreenshotSetup.output(
  start_login_url: ScreenshotSetup.epd_login_url(organization, start_dossier),
  measure_url: ScreenshotSetup.epd_app_url(organization, start_dossier, "measure"),
  protocol_name: auto_protocol.protocol.name,
  auto_protocol_name: auto_protocol.name,
  start_form_url: "https://#{organization.key}.#{ScreenshotSetup::ROM_HOST}/epd/dossiers/#{start_dossier.id}/protocol_subscriptions/new?" \
                  "#{{auto_protocol_id: auto_protocol.id, respondent_id: start_dossier.patient_respondent.id}.to_query}",
  running_login_url: ScreenshotSetup.epd_login_url(organization, running_dossier),
  overview_url: ScreenshotSetup.epd_app_url(organization, running_dossier, ""),
  subscription_url: ScreenshotSetup.epd_app_url(organization, running_dossier,
                                                "protocol_subscriptions/show/#{subscription.id}"),
)
