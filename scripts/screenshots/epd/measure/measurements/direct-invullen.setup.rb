# Data for the screenshots on epd/measure/measurements/direct-invullen.
#
# Runs inside the roqua dev app via `bin/rails runner`, on top of the demo org seed.
# Safe to run repeatedly: it resets its own dossier each time.

require_relative "../../../setup_helpers"

organization = Organization.find_by!(key: "demo")

# Auto ROM / Evaluatie holds a single client questionnaire (OQ-45), which keeps the
# form short. OQ-45 uses the current questionnaire renderer and has required
# questions, so it shows the warning you get when you save a paper form with gaps.
measurement = organization.protocols.find_by!(name: "Auto ROM").measurements.find_by!(name: "Evaluatie")
measurement.measured_questionnaires.joins(:questionnaire).find_by!(questionnaires: {key: "oq45"})

dossier = ScreenshotSetup.reset_dossier(organization, epd_id: "docs-direct-invullen")

ScreenshotSetup.output(
  epd_login_url: ScreenshotSetup.epd_login_url(organization, dossier),
  choose_url: ScreenshotSetup.epd_app_url(organization, dossier, "fill_out_wizard_new/#{measurement.id}/choose"),
)
