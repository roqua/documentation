# Themes

Issues that cut across pages. Decisions are marked **Decision**, with a recommendation.

## T1. Screenshots have no working pipeline

`roqua` has specs that take screenshots (`spec/features/screenshots/*.rb`, helper in
`spec/support/screenshot_helpers.rb`), but:

- They write to `roqua/doc/documentation/content/assets/images/screenshots/`, a path
  from an older docs setup. Someone has to copy the files to `public/screenshots/` here
  by hand. That folder still holds about 100 old files.
- They are skipped on CI (`save_screenshot` returns early when `CI=true`), so nobody
  notices when a scenario breaks. Several scenarios are commented out, for example the
  reports ones in `epd_spec.rb:290-322`.
- Only 28 of the 83 images used in the docs have a spec. All images under
  `public/screenshots/epd/` and `prefillers/`, the release notes images and the
  department images were made by hand.
- Names are flat and numbered (`dossier_quests4a.png`), so you can't tell from a name
  which page uses an image.

**Decision D1 (decided): scripts in this repo, run against the roqua dev server.**
Each docs page with screenshots gets a setup script, which puts the dev database in the
right state with `bin/rails runner` starting from the demo org seed, and a Playwright
script that captures cropped images. See `scripts/screenshots/README.md`. The old specs
in `roqua` are not used. The Klaarzetten page is the first one done this way, and is
the example for the others.

Guidelines that came out of it:

- Crop to the part of the screen the text is about. Leave out the top bar and
  menus: they change most often, and they made most of the old images outdated.
- Use fictional people only (`ScreenshotSetup.reset_dossier` makes "Sanne Voorbeeld").
- Highlight sparingly, at most one element per image.
- Name images `<module>/<page>-<what>.png`.

## T2. The navigation in the docs no longer matches the app

- EPD: the left icon bar is gone. Everything is under "Menu", grouped "Data verzamelen" /
  "Analyse" / … (`roqua/app/models/organization_navbar.rb`). Pages still say "klik op het
  icoontje" (outcome, first_use) or "de knop bovenaan de timeline" (reports).
- Beheermodule: the sidebar was regrouped on 2026-08-25
  (`app/views/layouts/_admin_redesign_sidebar.html.haml:25-72`). It now has a top level
  (Overzicht, Statistieken, Release notes) and the groups Dossiers, ROM-config, Data,
  Integratie, Gebruikers and Organisatie. There is no "Overig" any more. Several page titles
  differ from menu labels ("Single sign-on tokens" vs "Authenticatietokens", "Data-exports"
  vs "Nachtelijke CSV export").

**Decision D2: should the docs sidebar mirror the app's menu?**
Recommendation: yes for the Beheermodule. Use the same groups and the exact menu labels
as page titles, so that a reader looking at the app finds the page. Do this as one
mechanical branch (move files, keep redirects or anchors the app links to, e.g.
`protocols/#vragenlijsten`) before rewriting pages. For the EPD module, keep the current
grouping by task and name the menu path at the top of each page.

## T3. The "why" belongs on feature pages

`features/index.mdx` already sets out the model. Feature pages tell the whole story (what
it's for, setup, what the medewerker sees, what the respondent notices, what ends up in
the data, pitfalls). Screen pages describe one screen and link to the feature page. Only
`features/self-initiables.mdx` follows that model today. The audit keeps finding
explanations that span modules and have nowhere to go.

Candidate feature pages, from the findings:

- **Automatische protocollen**: admin setup (protocol tab), starting one in the EPD,
  respondent unsubscribing, the portal's "Stop dit protocol", bulk start
- **Non-respons**: two routes with different reason lists, the automatic non-response
  when the end date passes, reason codes in the export (`epd/measure/measurements/non-respons`,
  `epd/overview/pending-responses`)
- **Rapporten**: template, wizard, visibility in the portal, ONS archive (`epd/reports F7`)
- **Cliëntportaal**: setting/right, "Beheer login", 2FA, what the client sees
  (`epd/client-portal-login F8`)
- **Afdelingen**: filtering in the EPD, Reply-To address, `_location` in the export
- **Demografie en normgroepen** (`epd/client-data F7`)
- **Uitnodigingen en herinneringen**: templates, sending, delivery status, E-mailfouten,
  SMS

**Decision D3: is this list the set of feature pages to aim for?**
Recommendation: yes. Start with Automatische protocollen and Non-respons, which have the
most scattered and contradictory text today.

## T4. Content describing things that are gone

Delete these or rewrite them from scratch. Don't patch them.

- `admin/other/medo_migratie.mdx`: the migration is over, and the Medoq code was removed
  on 2026-10-24 (#972). Move the research-number explanation to the Dossiers page.
- `admin/overview.mdx`: Overzicht now only shows announcements. The statistics moved to
  "Statistieken".
- `admin/settings.mdx`: most of the described settings no longer exist. ORU has its own
  page now.
- `epd/first_use.mdx`: there is no first-use prompt any more.
- `admin/users.mdx`: the EPD right "Alle rechten" no longer exists.
- `epd/reports.mdx`: the Word download and the regenerate button.

**Decision D4: delete the Medo migration page?** Recommendation: yes, see above.

## T5. Language and terminology

- **Decision D5: "je" or "u"?** Pages mix both, sometimes within one page.
  Recommendation: "je". Most pages use it already, and so does the app ("Welk soort
  respondent wil je toevoegen?").
- Follow the domain language in `roqua/CONTEXT.md`: "invulling" rather than "respons" or
  "response", "cliënt" rather than "patiënt". The glossary needs to match it
  (`glossary`).
- Write button labels exactly as the app does. The docs use Title Case ("Rapport
  Aanmaken"), the app uses sentence case.
- Some titles are English ("Glossary", "Client respondent login").
- Nine pages use `<ul class="hints">` / `hints-sidebar`, left over from Docusaurus. The
  site doesn't style those classes. Use Starlight asides (`:::tip`) or plain lists.

## T6. The respondent side is undocumented

Nothing explains what a respondent sees: logging in with the link or personal code, error
messages (expired link, blocked after wrong codes), the progress page, unsubscribing, the
cliëntportaal. Medewerkers get these questions from respondents. See the "Respondent side"
table in `gaps.md`.

**Decision D6: is a respondent-side section in scope?** Recommendation: yes. Make it a
third module ("Wat de respondent ziet"), written for medewerkers who need to help a
respondent, not for respondents themselves.

## T7. Found along the way: possible app issues

These are for the app team, not the docs. Don't document around them before someone has
decided whether they are bugs.

- The department field "Afzenderadres e-mails" is actually used as Reply-To
  (`app/use_cases/notifications/send_by_email.rb:50`). The label is misleading.
- Export formats show "Wordt uitgefaseerd" after 9 months and "Verlopen" after a year,
  but a weekly job deletes formats older than a month
  (`app/cron_jobs/cleanup_expired_export_versions.rb`) (`admin/data_exports`).
- "Response Import Bestanden" and "IP-filter EPD en Admin" check a different right in
  the sidebar than on the page itself (`admin/index`).
- "Opnieuw genereren" for reports only exists on an old page that nothing links to
  (`epd/reports F3`).
- Removing an own-initiative right shows a confirmation that talks about "de
  klaargezette …" (`features/self-initiables F2`).
- The prefiller unit hint contradicts the code (`admin/rom_config/prefillers`).
- Two ways to fill in lab values exist side by side: the FHIR prefiller and the new lab
  fields. Which one is current? (`features/lab-results F3`)

Found while rewriting the "Vragenlijsten afnemen" pages:

- Searching "Nieuwe meting" for a protocol name shows everything in that protocol, and
  ignores the "Type meting" and "Respondenten" filters (`features/Measure/Choose/functions.ts`).
- Direct invullen: pick "Overnemen van papier", change the date, switch back to
  "Interview", and the hidden date is still sent (`CreateDirect/index.tsx`, not tried in
  the app). Leaving a direct session without saving leaves an open invulling for a
  year that nobody can see or open.
- Non-respons: deleting one leaves its lists active in the export with an empty
  `_non_response` column. The form accepts a "Datum meting" in the future.
- Automatisch protocol: "Stoppen..." on the new page stops with reason `unspecified`, so
  the timeline shows no reason; the old page records "door een medewerker". Its
  confirmation doesn't say that open lists are removed too. `activities.json` has no
  text for `UNSUBSCRIBED_BY_RESPONDENT`. "Voor wie wil je dit auto protocol starten?"
  shows an empty list when no respondent fits.
- Uitnodigingsbrieven: "Filter op protocol:" shows the team filter's text. A manual
  "Verstuur e-mail" is recorded as event "uitnodiging", not "handmatig verzonden".
- Untranslated or odd text: "Search", "No results.", "Select all", "Loading..." in the
  questionnaire table; "Preview", "From:", "To:", "Subject:" and the aria label
  "preview.documentAriaLabel" in the invitation preview; "Emailadres:" hard-coded;
  "organizatie", "vaneen", "1 auto-protocollen en 1 handmatige metingen"; "taal ." in
  the non-response reasons; the birth date in the dossier header in English ("Wed Mar
  14 1990"); "u" in several `FillOutWizard.json` strings.
