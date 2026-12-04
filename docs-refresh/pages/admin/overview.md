# Overzicht

Page: `src/content/docs/docs/admin/overview.mdx`
Status: rewrite
Reader: Any admin user landing in the Beheermodule; a ROM coordinator or contract owner who wants usage figures.

## Purpose
"Overzicht" is now the start page with announcements from RoQua; the usage figures moved to a separate "Statistieken" page. The doc page should describe the announcements briefly and get a sibling page for Statistieken that explains what the numbers mean (completions, SMS and emails sent, comparison period) and what they are useful for (usage reports, SMS costs, spotting a drop after a configuration change).

## Findings

### F1. "Overzicht" no longer shows statistics
Type: outdated
The page says "Op deze pagina zie je een aantal statistieken". The dashboard now only lists announcements, or "Er zijn momenteel geen mededelingen." (`app/views/admin/organizations/dashboard/show.html.haml:3-18`, `app/controllers/admin/organizations/dashboard_controller.rb:3-5`, `config/locales/admin_area/dashboard.nl.yml`). Rewrite the page around announcements: what RoQua posts there and that every admin of the organization sees them.

### F2. Statistics have their own page, undocumented
Type: gap
Menu "Statistieken" (`_admin_redesign_sidebar.html.haml:27`) shows, for "4 weken", "12 maanden" or "Alles": "Ingevulde vragenlijsten", "Verzonden sms'jes", "Verzonden e-mails" with the change against the previous period, charts per day or month, and "Ingevuld per vragenlijst" (`app/views/admin/organizations/statistics/index.html.haml`, `config/locales/admin_area/statistics.nl.yml`). Figures run up to and including yesterday ("Tot en met %{date}"). Prepared questionnaires ("#klaargezet") are no longer shown, and SMS counting changed (`doc/release_notes/2026-11-25-statistieken-vernieuwd.md`). Write a Statistieken page; move the current text there.

### F3. No "why" for the numbers
Type: why
Explain who uses these figures: a ROM coordinator checking response trends, a contract owner checking SMS/email volume, an admin checking that a new auto protocol actually produces completions. Note that any account with access to the organization can see both pages, no specific right needed (`statistics_controller.rb:9-11`, `dashboard_controller.rb:10-12`).

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/overzicht.png` | Old top navbar, "Statistieken" with 14-day table of klaargezet/ingevuld and totals per questionnaire | outdated: old navbar; dashboard now shows announcements; stats page has charts and periods, no "#klaargezet" | `spec/features/screenshots/admin_spec.rb` (scenario 'dashboard' still visits the dashboard; must be changed to visit the statistics page) |
