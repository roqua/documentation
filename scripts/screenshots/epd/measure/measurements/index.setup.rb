# Data for the screenshots on epd/measure/measurements (Handmatige metingen).
#
# Runs inside the roqua dev app via `bin/rails runner`, on top of the demo org seed.
# Safe to run repeatedly: it resets its own dossier each time.

require_relative "../../../setup_helpers"

organization = Organization.find_by!(key: "demo")

# Treat / Meting has lists for both the client and the medewerker, so it shows two tabs.
measurement = organization.protocols.find_by!(name: "Treat").measurements.find_by!(name: "Meting")
# Shows the "Eigen initiatief toestaan" button, so all client actions are in one image.
measurement.update!(show_self_initiable_ui: true)

mansa, sra34, honos, panss = %w[mansa sra_34 honos panss].map do |key|
  measurement.measured_questionnaires.joins(:questionnaire).find_by!(questionnaires: {key:})
end

# MANSA was filled out three weeks ago and stays valid for 3 months, so it shows
# "Recentelijk" and is not checked, although it is preselected. SRA-34 was filled out
# long ago, shows a date and is checked.
mansa.update!(timespan_value: 3, timespan_unit: "months", preselected: true)
sra34.update!(timespan_value: nil, timespan_unit: nil, preselected: true)
measurement.measured_questionnaires.where.not(id: [mansa.id, sra34.id]).find_each do |mq|
  mq.update!(timespan_value: nil, timespan_unit: nil, preselected: false)
end

dossier = ScreenshotSetup.reset_dossier(organization, epd_id: "docs-handmatige-metingen")
ScreenshotSetup.completed_response(dossier, mansa.questionnaire, completed_at: 3.weeks.ago)
ScreenshotSetup.completed_response(dossier, sra34.questionnaire, completed_at: 7.months.ago)

ScreenshotSetup.output(
  epd_login_url: ScreenshotSetup.epd_login_url(organization, dossier),
  choose_url: ScreenshotSetup.epd_app_url(organization, dossier, "fill_out_wizard_new/#{measurement.id}/choose"),
  professional_lists: [honos.name, panss.name],
)
