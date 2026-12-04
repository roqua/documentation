# Dossiers

Page: `src/content/docs/docs/admin/dossiers.mdx`
Status: rewrite
Reader: A researcher or project admin running a study without EPD link, who creates participants, imports them in bulk and opens their dossier to send questionnaires.

## Purpose
The page should explain what an internally managed dossier is (a dossier that lives only in RoQua, not in an EPD), when an organization uses it (research, testing), which dossiers appear in the list, what the patient number and test flag mean for the data export, and how to get from the list into the dossier. The current page describes a table, buttons and a column picker that no longer exist.

## Findings

### F1. Table UI has changed completely
Type: outdated
No "Columns" button, no "Open EPD" button, no per-column sorting. Current controls (`app/views/admin/organizations/dossiers/index.html.haml:13-35`, `_dossiers_table.html.haml`, `config/locales/admin_area/dossiers.nl.yml`):
- Search field "Zoeken op patientnummer, naam, contactgegevens of metadata".
- "Sorteren op" select plus "oplopend/aflopend" toggle.
- Filters "Toon naam en contactgegevens" and "Toon extra velden".
- Columns: Patiëntnummer (with "Tester"/"EPD" badges and the research number below it), Demografie, Aangemaakt, Laatste meting, G/I/T, actions.
- Actions are icons: open (external-link icon, opens in a new tab) and edit (pencil).
Page title is "Dossiers"; the heading "Ongekoppelde dossiers" is gone ("Ongekoppelde dossiers heet nu dossiers in het menu", `doc/release_notes/2026-07-01-pdf-privacy-admin-verbeteringen.md`).

### F2. Statistics are now one "G / I / T" column
Type: outdated
The three columns "Gemiste/Ingevulde/Totaal Metingen" are combined into "G / I / T" plus a completion percentage (`_dossiers_table.html.haml:16-21, 54-61`). Missed is shown in red when above zero. Explain what "gemist" means (expired without completion, see Vervalperiode on the settings page).

### F3. "Gegevens wijzigen" is the old EPD button
Type: outdated
Editing a dossier is done with the pencil in the admin list, which opens a form with Patiëntnummer (read-only, "Aanpassen" link to renumbering), Testdossier, patient name/email/mobile/pronouns, Demografie (gender and birth date, "only used for norm groups and scores"), and "Custom Metadata" (`app/views/admin/organizations/dossiers/edit.html.haml`). The screenshot `gegevens-wijzigen.png` shows the old EPD header button. Also line 39-40 refers to a page "Deelnemer weergeven" that does not exist.

### F4. Which dossiers are listed
Type: why
The list shows dossiers created in the admin, dossiers from self-registration pages ("Aanmeldpaginas") and test dossiers, including EPD test dossiers marked "EPD" (`app/models/dossier.rb:75-78`, controller comment `dossiers_controller.rb:2-4`). EPD dossiers cannot be edited here (`_dossiers_table.html.haml:67`). The "Dossiers" menu item only appears when RoQua enabled internally managed dossiers for the organization (`_admin_redesign_sidebar.html.haml:31`). Explain this so readers do not search for missing patients.

### F5. Claim about what reaches the CSV export is imprecise
Type: outdated
Page: "De persoonsgegevens vallen niet door in de CSV data exports, het onderzoeksnummer wel." In the create form, the research number is entered as "Patiëntnummer" (hint: "Als je zelf onderzoeksnummers uitgeeft, vervang dan dit automatisch gegenereerde nummer met je eigen.", `new.html.haml:9`, `dossiers.nl.yml` `auto_generated_epd_id`). That patient number goes into the CSV as `patient_id`. A separate research number stored in "Custom Metadata" (extra field) does not; it is only in the SQLite export (`app/models/data_export/questionnaire_headers.rb:36-61`). Say so explicitly; this is what researchers need to link data.

### F6. Testdossier excludes data from the export
Type: why
The "Testdossier" checkbox on create (`new.html.haml:10`) means responses are left out of the CSV export by default (`app/models/data_export/questionnaire_data.rb:34`). It cannot be changed after creation (edit form shows it disabled, `edit.html.haml:11`). This is a real pitfall: a participant accidentally created as tester has no data in the export. Document it.

### F7. Import and export buttons not mentioned
Type: gap
The page has "Importeren" (dossier import from CSV, with help text in `app/views/admin/organizations/dossier_import_files/_import_help.nl.html.haml`) and "Exporteren" (only with the Data Exports right) (`index.html.haml:5-8`). Recent fixes for Excel "CSV UTF-8" files and row-level errors (`doc/release_notes/2026-11-15-dossierimport-robuuster.md`) are worth documenting as tips.

### F8. Bulk actions belong next to this page
Type: gap
"Uitnodigen in bulk" and "Automatische protocollen in bulk starten" are in the same menu group and are how research projects invite many participants (`_admin_redesign_sidebar.html.haml:33-34`). They have a review/approve step and a "Resultaat" column per dossier (`doc/release_notes/2026-09-08-bulkacties-resultaat.md`). Add pages for them, or at least link.

### F9. Demographics vs personal data
Type: why
The form separates "Demografie" from personal details with the explainer "Demografische gegevens worden alleen gebruikt voor het berekenen van normgroepen en scores. Ze worden niet gebruikt voor notificatiemails." (`dossiers.nl.yml`). Worth repeating: wrong gender/birth date gives wrong norm scores.

### F10. Language and images
Type: language
Mixes "u" (line 28, 38) with impersonal style. Image alt texts are "Alt text". Uses relative images next to the .mdx instead of `/screenshots/`. "Columns" quoted in English.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `ongekoppelde-dossiers.png` (relative) | Old top navbar, "Maak dossier", search, "COLUMNS", separate Gemiste/Ingevulde/Totaal columns, "Open EPD" buttons | outdated: sidebar layout, filters/sort controls, G/I/T column, icon actions | none |
| `gegevens-wijzigen.png` (relative) | Old EPD header with "Gegevens Wijzigen" tooltip | outdated: old EPD UI; editing is done via the pencil in the admin list | none |
