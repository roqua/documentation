# Data for the screenshots on epd/measure/measurements/klaarzetten.
#
# Runs inside the roqua dev app via `bin/rails runner`, on top of the demo org seed.
# Safe to run repeatedly: it resets its own dossier each time.

require_relative "../../../setup_helpers"

organization = Organization.find_by!(key: "demo")

# Winterdepressie / Evaluatie has three client questionnaires, which is enough to show
# each state of the "Laatst ingevuld" column.
measurement = organization.protocols.find_by!(name: "Winterdepressie").measurements.find_by!(name: "Evaluatie")
idssr, vvv, winterdepr = %w[idssr vvv winterdepr].map do |key|
  measurement.measured_questionnaires.joins(:questionnaire).find_by!(questionnaires: {key:})
end

# IDS-SR was filled out last week and is valid for 4 weeks, so it shows "Recentelijk"
# and is not preselected. VVV was filled out months ago and shows a date. The winter
# depression questionnaire was never filled out and shows "-".
idssr.update!(timespan_value: 4, timespan_unit: "weeks", preselected: true)
vvv.update!(timespan_value: nil, timespan_unit: nil, preselected: true)
winterdepr.update!(timespan_value: nil, timespan_unit: nil, preselected: true)

dossier = ScreenshotSetup.reset_dossier(organization, epd_id: "docs-klaarzetten")
ScreenshotSetup.completed_response(dossier, idssr.questionnaire, completed_at: 8.days.ago)
ScreenshotSetup.completed_response(dossier, vvv.questionnaire, completed_at: 5.months.ago)

ScreenshotSetup.output(
  epd_login_url: ScreenshotSetup.epd_login_url(organization, dossier),
  choose_url: ScreenshotSetup.epd_app_url(organization, dossier, "fill_out_wizard_new/#{measurement.id}/choose"),
)
