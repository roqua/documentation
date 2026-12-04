# Migratie van Medo naar RoQua

Page: `src/content/docs/docs/admin/other/medo_migratie.mdx`
Status: rewrite
Reader: A researcher who used Medo(q) and now manages the same project in the RoQua Beheermodule.

## Purpose
The page served a one-time migration. The migration is finished and the code that supported it has been removed, so the page now describes a process nobody can follow. Only the Medo-to-RoQua vocabulary mapping and the research-number explanation still have value, and both belong on the Dossiers page.

## Findings

### F1. The migration flow no longer exists
Type: outdated
"Voorbeeldmodus" and "Migreer dit project" are gone; Medoq-specific code was removed on 2026-10-24 ("refactor: remove Medoq-specific code (#972)", which deleted `app/use_cases/medo/convert_archived.rb` and the sync steps). Only a historical `MedoConversion` record model remains, "Consider removing this model from 2028" (`app/models/medo_conversion.rb:1-3`). Recommend: delete the page, or reduce it to a short "Coming from Medo?" box on the Dossiers page.

### F2. Relative links are broken
Type: structure
Links `../data_exports/`, `../dossiers/`, `../users/` resolve to `/docs/admin/other/...` because the page lives in `admin/other/`. They should be `../../data_exports/` etc. or absolute `/docs/admin/...`.

### F3. Button and column descriptions are outdated
Type: outdated
- "Open" and "Bewerk" buttons are icon buttons now (external-link and pencil) (`app/views/admin/organizations/dossiers/_dossiers_table.html.haml:64-69`).
- "Ongekoppelde dossiers" is now "Dossiers" (`doc/release_notes/2026-07-01-pdf-privacy-admin-verbeteringen.md`).
- The patient-number column shows the patient number on top and the research number (dossier metadata `research_number`) below it in grey (`_dossiers_table.html.haml:33-41`), the opposite of what the page and screenshot describe ("het onderzoeksnummer staat bovenaan").
- "Bulk aanmelden" mapping and the left-menu location are fine ("Uitnodigen in bulk", "Automatische protocollen in bulk starten" under Dossiers).

### F4. Keep the research-number explanation
Type: why
The section on `md-` numbers vs research number explains why migrated dossiers have two identifiers and that only the patient number goes into the CSV export (the research number is dossier metadata and only appears in the SQLite export, see dossiers.md F5). Move a short version to the Dossiers page.

### F5. Language
Type: language
Uses `::::note` (four colons) where the rest of the site uses `:::note`. Mixes "Medo" and the product name "Medoq" seen in the screenshots and code.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/medo-migration/export-medo.png` | Medoq "Projectgegevens" page with "Export downloaden" | unclear: Medoq UI, historical; obsolete with the page | none |
| `/screenshots/medo-migration/deelnemers-medo.png` | Medoq "Deelnemers" table | unclear: Medoq UI, historical; obsolete with the page | none |
| `/screenshots/medo-migration/dossier-table-two-types-of-ids.png` | RoQua dossier table crop, research number on top, md- number below, Gender/Geb.dat. columns | outdated: current order is patient number on top, research number below; columns merged into "Demografie" | none |
| `/screenshots/medo-migration/dossier-edit-md-id.png` | Dossier edit, Patiëntnummer with "Aanpassen" link, Testdossier | ok: matches `dossiers/edit.html.haml:9-11` | none |
| `/screenshots/medo-migration/dossier-edit-onderzoeksnummer.png` | "Custom Metadata" with Onderzoeksnummer, "Patiënt updaten" | ok: matches `edit.html.haml:30-35` | none |
