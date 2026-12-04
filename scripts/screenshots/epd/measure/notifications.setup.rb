# Data for the screenshots on epd/measure/notifications.
#
# Runs inside the roqua dev app via `bin/rails runner`, on top of the demo org seed.
# Safe to run repeatedly: it resets its own dossier each time.

require_relative "../../setup_helpers"

organization = Organization.find_by!(key: "demo")
dossier = ScreenshotSetup.reset_dossier(organization, epd_id: "docs-notifications")
patient = dossier.patient_respondent

# Sending any e-mail to an address clears the bounces for that address, in every dossier.
# Other screenshot scripts e-mail the shared example address, so this one uses its own.
patient.update!(email: "s.voorbeeld@example.com")

# Earlier runs left invitations and a bounce behind; reset_dossier doesn't know about those.
dossier.email_bounces.destroy_all
Notification.where(respondent: dossier.respondents).destroy_all

# Two lists are pending for the client, so step 1 shows a count.
FillOutRequests::Create.run!(
  dossier:, respondent: patient,
  response_preparations: ResponsePreparation.for_questionnaires(Questionnaire.where(key: %w[idssr vvv]))
)

# A parent with nothing pending, so step 1 also shows the warning.
parent = dossier.respondents.find_or_initialize_by(respondent_type: "parent_version")
parent.update!(firstname: "Kees", lastname: "Voorbeeld", label: "Vader", email: "kees.voorbeeld@example.com")

# An invitation that went out twice. The first e-mail arrived; the second bounced
# because the mailbox was full, which also puts a warning on the respondent.
professional = organization.professionals.load_by_epd_id!(ScreenshotSetup::PROFESSIONAL_EPD_ID)
template = organization.notification_templates.find_by!(name: "Algemene RoQua uitnodiging")
notification = Notifications::Create.run!(
  respondent: patient, professional:, notification_template: template,
  notify_by: ["email"], notified_by: "email", notification_type: "direct",
  created_at: 9.days.ago, generate_activity: true
)
first_sent = 9.days.ago
last_sent = 2.days.ago
notification.notification_transmissions.create!(kind: :email, event: :direct, professional:, sent_at: first_sent)
notification.notification_transmissions.create!(
  kind: :email, event: :direct, professional:, sent_at: last_sent,
  bounced_at: last_sent + 1.minute, bounce_type: "soft-bounce", bounce_category: :mailbox_full,
  bounce_reason: "452 4.2.2 Mailbox full"
)
notification.update_columns(sent_at: last_sent)
dossier.email_bounces.create!(
  respondent_type: patient.respondent_type, email: patient.email, bounce_type: "soft-bounce",
  reason: "452 4.2.2 Mailbox full", last_date: last_sent + 1.minute, notification:
)

ScreenshotSetup.output(
  epd_login_url: ScreenshotSetup.epd_login_url(organization, dossier),
  new_url: ScreenshotSetup.epd_app_url(organization, dossier, "notifications/new"),
  show_url: ScreenshotSetup.epd_app_url(organization, dossier, "notifications/show/#{notification.id}"),
)
