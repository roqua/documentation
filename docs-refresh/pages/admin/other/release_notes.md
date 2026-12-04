# Release notes

Page: `src/content/docs/docs/admin/other/release_notes.mdx`
Status: update
Reader: A functional admin who wants to know what changed in RoQua recently and who in the organization should get the monthly change email.

## Purpose
The page should say where to find the change overview, how to read it (impact, monthly grouping), who receives the monthly email and how to manage that list, and which right that needs. It is recent and mostly accurate; the menu path changed and the right for managing recipients is not mentioned.

## Findings

### F1. Menu path is outdated
Type: outdated
"Onder **Overig → Release notes**". Release notes is now a top-level item next to Overzicht and Statistieken (`app/views/layouts/_admin_redesign_sidebar.html.haml:25-28`). The in-app release notes themselves still say "Extra → Release notes" (`doc/release_notes/2026-07-27-release-notes-in-de-app.md`, `2026-08-17-*.md`); those are historic and can stay, but the doc should use the current path.

### F2. Managing recipients needs the "Instellingen" right
Type: gap
The "Ontvangers beheren" button only shows for users with the right "Instellingen" (`app/views/admin/organizations/release_notes/index.html.haml:5-7`, `release_note_subscribers_controller.rb:32`). Reading the overview needs no right (`release_notes_controller.rb:13-15`). State both.

### F3. When the monthly email is sent
Type: gap
The summary goes out on the first day of the month and is skipped in months without changes (`doc/release_notes/2026-08-17-maandelijks-releaseoverzicht.md`). Useful for admins wondering why no email arrived.

### F4. Impact badge
Type: gap
Major changes get a "Grote wijziging" badge in the list (`app/helpers/admin/organizations/release_notes_helper.rb:8-12`). Mention it as the quick way to spot changes that need action.

### F5. "Not yet built" note is still accurate; add an owner
Type: why
The note "De aankondigingen bij grote veranderingen worden nog gebouwd." still holds: `app/mailers/release_note_mailer.rb` only has `digest`. Announcements do appear on the Overzicht start page (see overview.md). Mention that, and remember to remove the note when announcement mails ship.

### F6. Structure
Type: structure
Move out of "Overig" to top level (see other/index findings). `beleid/releasebeleid.md` links to the current URL.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/admin_release_notes_index.png` | New sidebar layout but with old groups (INSTELLINGEN, OVERIG), breadcrumb "Overig / Release notes" | outdated: sidebar groups and breadcrumb changed on 2026-08-25; content area matches current view | none |
| `/screenshots/admin_release_notes_recipients.png` | Recipients list with "Ontvanger toevoegen", breadcrumb "Overig / Release notes / ..." | outdated: breadcrumb and sidebar groups; content area ok | none |
