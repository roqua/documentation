# Data-exports

Page: `src/content/docs/docs/admin/data_exports.mdx`
Status: rewrite
Reader: A researcher or data manager who downloads ROM data for analysis and wants to know what is in it, how fresh it is, and how to keep scripts working when the format changes.

## Purpose
The page should explain what the nightly CSV export contains (which responses, which dossiers, which columns), what an "exportformaat" is and why it changes, how long an old format stays available, and how this relates to the SQLite export and the ORU-koppeling. It currently gives three short hints, one of which is wrong, and says nothing about which data is left out.

## Findings

### F1. Old export formats are kept about a month, not a year
Type: outdated
The page says "Formaten worden één jaar lang ondersteund." A weekly job deletes every export version created more than a month ago, except the newest one and the one pinned for ORU (`app/cron_jobs/cleanup_expired_export_versions.rb:3-8`, `config/schedule.rb:2-8`, changed 2026-04-01 in #663). In practice an older format disappears within weeks after a newer one appears. This is the most important fact for a researcher with an analysis script. Fix the text. Note: the index view still shows a "Wordt uitgefaseerd" badge after 9 months and "Verlopen" after a year (`app/views/admin/organizations/data_exports/index.html.haml:29-38`, `config/locales/admin_area/data_export.nl.yml` `deprecation_description`), which contradicts the cleanup job. Confirm with the team which is intended before documenting.

### F2. Explain why a new format appears
Type: why
A new export version is only stored when the column headers differ from the previous one, i.e. when a questionnaire in use changed or was added (`app/models/export_version.rb:51-59`). The new one is named "Exportformaat van na <datum>", the previous one is renamed "Exportformaat van vóór <datum>". Readers need this to understand why the list grows and why their columns moved. Link "Bekijk verschillen" to that explanation.

### F3. Wrong link label
Type: outdated
Doc says "Verschillen bekijken"; the link is "Bekijk verschillen" (`data_export.nl.yml` `inspect`). The diff page has "Per vragenlijst weergeven" / "Alle vragenlijsten weergeven" and a legend of colour codes (added, removed, renamed, moved) (`app/views/admin/organizations/data_exports/_legend.html.haml`). Describe the legend; it is the actual tool for migrating a script.

### F4. Badges on the list are not explained
Type: gap
Rows can carry "ORU" (this format is used for ORU messages), "Gefaald" (this version could not be generated, RoQua is notified), "Wordt uitgefaseerd", "Verlopen" (`index.html.haml:26-38`). The "Sleutel (gelijk op acceptatie en productie)" column is the key to compare formats between environments. None of this is on the page.

### F5. What is not in the export
Type: why
Not mentioned anywhere:
- Responses of test dossiers ("Testdossier") are left out unless RoQua enables `test_dossiers_in_exports` (`app/models/data_export/questionnaire_data.rb:34`, `app/models/organization/org_settings.rb:32`).
- Personal data (names, contact) is never in the CSV. `patient_id` is the dossier's patient number, but it is left empty for responses that are anonymised for researchers (measured questionnaire option "Responses anonimiseren in csv-export / geen oru") (`app/models/data_export/response_details.rb:7,38-40`). Gender/birth year depend on organization settings managed by RoQua (`org_settings.rb:26-27`).
- "Extra dossiergegevensvelden" (dossier metadata such as a research number) are not in the CSV, only in the SQLite export (`app/models/data_export/questionnaire_headers.rb:36-61` has no metadata fields; `app/models/sql_export/export_dossiers.rb:27`).
- Per-response metadata columns that are in it: protocol, auto protocol, measurement, location (team), open_from, non_response, completed_at etc. (`questionnaire_headers.rb:37-61`).
Researchers need this to know whether the export answers their question.

### F6. SQLite export moved to its own page
Type: outdated
The screenshot shows the "SQLite export download" block on this page. It is now a separate menu item "SQLite export" under "Data" (`app/views/admin/organizations/sql_exports/index.html.haml:6-8`). The CSV page is "Nachtelijke CSV export". Explain when to use which: SQLite keeps relations (a response filled out from several protocols, dossier metadata), CSV is one file per questionnaire.

### F7. Other pages in the "Data" group are missing
Type: gap
"Aangevraagde Exportbestanden" (on-demand exports such as the dossier export, `app/controllers/admin/organizations/export_files_controller.rb`) and "Response Import Bestanden" are not documented. At least link them from here.

### F8. Codebooks and SPSS
Type: gap
Text mentions the "codebooks" folder. The zip also contains SPSS syntax per questionnaire (`app/models/data_export.rb:70-71`). The questionnaire detail page in "Vragenlijstoverzicht" shows the export columns ("Exportvelden") per questionnaire, which is often quicker than the codebook (`config/locales/admin_area/questionnaires.nl.yml` `export_fields`). Mention both.

### F9. Required right
Type: gap
All "Data" pages need the right "Data Exports" (`data_exports_controller.rb:52-54`). Downloads are written to the audit log (`data_exports_controller.rb:27`). Worth one line for privacy officers.

### F10. Language and structure
Type: language
Title "Data-exports" vs menu "Nachtelijke CSV export". "dataexport" written as one word, elsewhere "data-export". Uses the custom `<ul class="hints">` list; the content is core information, not hints.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/dataexport.png` | Old top navbar, SQLite download block above the export table | outdated: old navbar; SQLite block moved to separate page; badges (ORU, Gefaald) missing | `spec/features/screenshots/admin_spec.rb` |
