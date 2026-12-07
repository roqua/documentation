# Data for the screenshots on epd/measure/measurements/non-respons.
#
# Runs inside the roqua dev app via `bin/rails runner`, on top of the demo org seed.
# Safe to run repeatedly: it resets its own dossier each time.

require_relative "../../../setup_helpers"

organization = Organization.find_by!(key: "demo")
protocol = organization.protocols.find_by!(name: "Auto ROM")

# The form is shown for "Eindmeting": a treatment that ends early is a typical reason
# to record a non-response instead of preparing the end measurement.
end_measurement = protocol.measurements.find_by!(name: "Eindmeting")
evaluation = protocol.measurements.find_by!(name: "Evaluatie")

dossier = ScreenshotSetup.reset_dossier(organization, epd_id: "docs-non-respons")
dossier.non_responses.destroy_all

# An earlier non-response, so the timeline has one to show.
NonResponses::CreateForMeasuredQuestionnaires.run!(
  dossier:,
  respondent: dossier.patient_respondent,
  measured_questionnaires: evaluation.measured_questionnaires.to_a,
  reason_code: "06",
  non_response_at: 3.weeks.ago.beginning_of_day.to_datetime
)

ScreenshotSetup.output(
  epd_login_url: ScreenshotSetup.epd_login_url(organization, dossier),
  choose_url: ScreenshotSetup.epd_app_url(organization, dossier, "fill_out_wizard_new/#{end_measurement.id}/choose"),
  overview_url: ScreenshotSetup.epd_app_url(organization, dossier, ""),
)
