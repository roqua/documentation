# Data for the screenshots on epd/measure/index ("Nieuwe meting").
#
# Runs inside the roqua dev app via `bin/rails runner`, on top of the demo org seed.
# Safe to run repeatedly: it resets its own dossier and the docs professional's
# favourites each time.

require_relative "../../setup_helpers"

organization = Organization.find_by!(key: "demo")
dossier = ScreenshotSetup.reset_dossier(organization, epd_id: "docs-vragenlijsten-afnemen")

# The login URL creates the docs professional, so get it before changing them.
login_url = ScreenshotSetup.epd_login_url(organization, dossier)
professional = organization.professionals.load_by_epd_id!(ScreenshotSetup::PROFESSIONAL_EPD_ID)

# "Toon alle" in the department filter, and no one-time hint about stars above the
# list: the images show the page as someone who has used it before sees it.
organization.settings.update!(require_team_when_selecting_questionnaire: false)
professional.update!(team: nil, hidden_tutorials: (professional.hidden_tutorials | ["measurePageFavorites"]))

# One starred protocol, so the list shows a favourite at the top, opened.
professional.favorites.destroy_all
professional.favorites.create!(item: organization.protocols.find_by!(name: "Winterdepressie"))

ScreenshotSetup.output(
  epd_login_url: login_url,
  measure_url: ScreenshotSetup.epd_app_url(organization, dossier, "measure"),
)
