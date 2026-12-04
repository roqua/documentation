# Instellingen

Page: `src/content/docs/docs/admin/settings.mdx`
Status: rewrite
Reader: A functional admin who changes organization-wide behaviour (fill-out period, expiry, data retention, login methods) and needs to know the consequences for staff, respondents and data.

## Purpose
Each setting on this page has organization-wide consequences: questionnaires turning red, open questionnaires expiring into non-response, patient details being wiped. The page should list every field, say what it does, who notices it, and what happens to existing data when you change it. Today half the page is about the ORU migration (which moved to another page) and two of the described settings no longer exist.

## Findings

### F1. Settings described that no longer exist
Type: outdated
The intro mentions "weergave van een link naar de handleiding" and "behandelaren gevraagd ... hun persoonlijke gegevens". Neither field exists on the page anymore (`app/views/admin/organizations/settings/show.html.haml`; no locale string for them in `config/locales/admin_area/settings.nl.yml`). Remove.

### F2. ORU settings and migration moved to Integratie → ORU-koppeling
Type: outdated
"ORU-versie", "Genereer schema" and the 7-step "Migreren ORU-koppeling" procedure are no longer on Instellingen. They are on "Integratie → ORU-koppeling" (`app/views/admin/organizations/oru_endpoints/show.html.haml`, release note `doc/release_notes/2026-08-28-oru-koppeling-pagina.md`). That page also shows "Mirth-URL", "Laatste succes", "Laatste fout", "Maximale leeftijd van invullingen", "Maximaal aantal berichten per uur", "Verstuur anonieme invullingen", "Alleen vragenlijsten uit de ORU-versie" (`config/locales/models/oru_endpoint.nl.yml`). Schema generation needs a "Patiëntnummer" (dummy patient) and is blocked on production (`oru_endpoints_controller.rb:66-68`), which matches the "do this on acceptatie" advice. Move the migration procedure to a new ORU-koppeling page and update it (the "Instellingen opslaan" step is now on that page, the dummy patient field is new).

### F3. Field renamed: "Cache-tijd NAW" is "Bewaartermijn NAW"
Type: outdated
Label is "Bewaartermijn NAW", hint "Tijdspanne waarna NAW-gegevens uit RoQua worden gewist." (`settings.nl.yml`). Options: 1/6/12/24 uur, 1 week, 1 maand (`settings_controller.rb:53-62`). Default 1 month (`org_settings.rb:74`). The cleanup only applies to patients whose data comes from the EPD, and only to the patient respondent; it wipes names, home/work phone, address, country of birth; it keeps postcode, birth date, gender, mobile and email (`app/cron_jobs/cleanup_expired_patient_details.rb:4-11`). The doc's list of kept fields is roughly right; add that internally managed dossiers are not affected and that the data is fetched again on the next EPD sync.

### F4. Undocumented fields
Type: gap
Current fields (`show.html.haml`):
- "Algemeen": organization name (editable since `doc/release_notes/2026-10-05-organisatienaam-wijzigen.md`).
- "Selecteren van vragenlijst mag alleen als er een afdeling is geselecteerd" (forces EPD users to pick an Afdeling; makes the `_location` export column reliable, see departments page).
- "Vervalperiode": "Tijdspanne waarna niet ingevulde lijsten worden verwijderd en gemarkeerd als non-response." Default 1 year (`org_settings.rb:23`).
- "Actieve laboratoria": which lab providers are used for prefilling lab results.
- "Toegestane inlogmethoden": which admin login methods are allowed; an account may log in when it satisfies at least one (`settings.nl.yml` `permitted_logins_help`). Risk: unticking the only method you use can lock admins out.

### F5. "Invulperiode" vs "Vervalperiode": explain the difference and timing
Type: why
Invulperiode only colours open questionnaires red for staff; Vervalperiode actually removes them and records a non-response. The expiry date is fixed when the questionnaire is prepared (`app/use_cases/responses/create.rb:23`, `app/use_cases/fill_out_requests/create.rb:80-81`), so changing Vervalperiode only affects newly prepared questionnaires. Expired ones are processed by an hourly job with 6 hours grace (`app/cron_jobs/cleanup_expired_responses.rb:3-20`). Non-responses show up in the export column `_non_response`. This is exactly the consequence an admin needs before touching the field.

### F6. Settings that RoQua manages are invisible
Type: why
Several behaviours an admin may expect here are set by RoQua and not editable: test dossiers in export, gender/birth year in export, internally managed dossiers on/off (`org_settings.rb:26-32, 82`). Add one sentence saying these are set by RoQua on request.

### F7. Screenshot used twice, once cropped
Type: structure
The same `instellingen.png` is shown twice, once inside a 230px-high cropped div. With the ORU part gone, one up-to-date screenshot suffices. The page now sits under the "Organisatie" menu group together with Contactgegevens, E-mail, Clientportaal and Organisatie archiveren (`_admin_redesign_sidebar.html.haml:67-72`); none of those have pages.

### F8. Language
Type: language
"hangen verder geen consequenties aan" should be "hangen ... geen consequenties aan vast" / "zijn verder geen consequenties aan verbonden". Double space in "ORU-bericht te   verzenden". "Cache-tijd" is jargon. Uses "je" (consistent with recommendation).

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/instellingen.png` | Old top navbar; "Toon handleidingicoon", "Laat medewerkers ... eigen naam invullen", Invulperiode, Vervalperiode, Bewaartermijn NAW, ORU-versie | outdated: two checkboxes removed, ORU block moved, name/labs/login methods missing, sidebar layout | `spec/features/screenshots/admin_spec.rb` |
