# Rapporten

Page: `src/content/docs/docs/epd/reports.mdx`
Status: rewrite
Reader: A behandelaar who wants to turn a client's invullingen into a document: a letter to the huisarts, a team discussion, feedback to the client.

## Purpose
The page should explain:
- what a rapport is compared with Uitkomsten: a stored snapshot of chosen invullingen, rendered with a template;
- which of the two ways to create one to use;
- what "Zichtbaar voor de patiënt" does;
- what happens when you delete one.

It currently describes only the old Rails form. The entry point, the report page, the regenerate button and the Word download it mentions no longer exist or are no longer reachable.

## Findings

### F1. Entry point and the two ways to create a report
Type: outdated
Line 9 mentions a "Rapporten" button at the top of the timeline. It does not exist. The menu now has two items under "Analyse": "Rapporten" (the old Rails form) and "Rapporten (nieuw)" (a three-step wizard) (`roqua/app/models/organization_navbar.rb:72-89`, `roqua/config/locales/common/navbar.nl.yml`). The two run side by side for now (`roqua/doc/release_notes/2026-09-17-rapport-aanmaken-nieuwe-versie.md`). Explain both briefly and say which one to prefer.

### F2. The new wizard is not described
Type: outdated
The wizard has three steps (`roqua/frontend/apps/epd/src/locales/nl/Reports.json`, `features/Reports/new/templates.ts`):
1. "Template". Templates are grouped per protocol, with "Algemene templates" first, and can be filtered by "Afdeling".
2. "Antwoorden". A table with the columns Vragenlijst, Ingevuld op, Respondent and "Protocol › meting", plus "Suggestie herstellen", "Alles selecteren" and "Niets selecteren". RoQua explains its pre-selection: the latest answer per questionnaire, or everything within the template's period.
3. "Voorbeeld & aanmaken", with text fields, "Naam van het rapport", "Zichtbaar voor de patiënt in het portaal" and "Rapport aanmaken".

Make this the main flow on the page.

### F3. The report page changed
Type: outdated
Both ways now redirect to the new report page after creation (`roqua/app/controllers/epd/reports_controller.rb:15`), and the timeline links there too (`frontend/apps/epd/src/features/Timeline/Activities/ReportCreatedActivity.tsx:28`). That page has the buttons "Terug", "Verwijderen" (asks for confirmation), "PDF downloaden", "Afdrukken" and "Openen in nieuw tabblad" (`frontend/apps/epd/src/routes/$organizationKey.$dossierId/reports.show.$reportId.tsx`, `Reports.json` `show`). Remove from the page:
- the Word download (line 27);
- "de witte pijl" (line 27);
- "de rode knop" (line 31);
- "Opnieuw Genereren" (line 30). That button exists only on the old Rails show page (`roqua/app/views/epd/reports/show.html.haml:22-27`), which nothing links to any more, so in practice a report cannot be regenerated. Confirm with the team before saying so in the docs.

### F4. "Zichtbaar in patiëntportal" not explained
Type: why
The page never mentions the visibility setting. In both the old form (`new.html.haml:12`) and the wizard, a report can be made "Zichtbaar in patiëntportal". When it is, the report appears in the cliëntportaal under "Jouw rapporten" (`roqua/frontend/apps/client/src/routes/portal/index.tsx:105-108`). Clients only see it if they have an activated password account: the manage-login table says "Inzien van rapporten" needs a Wachtwoord. The default comes from the template ("Standaard zichtbaar voor patienten in patientportal", `roqua/config/locales/models/report_template.nl.yml:14`). This decides what a client gets to read, so it belongs on the page.

### F5. Consequences of creating and deleting a report
Type: why
Explain these consequences:
- A rapport is a snapshot of chosen invullingen rendered with a template (`roqua/CONTEXT.md` "Report"). It does not change when new invullingen arrive.
- Responses whose values are hidden from professionals are left out (`roqua/app/models/report.rb:76`).
- The wizard only offers questionnaires that belong to the template. If none exist, it warns that the report "zal dan weinig tonen" (`Reports.json` `noResponses`).
- Deleting is permanent. For organisations that send report PDFs to ONS, deleting also archives the document in ONS (`roqua/doc/release_notes/2026-11-06-ons-archive-deleted-reports.md`).
- Archived reports are shown as PDF (`features/Reports/show/ReportViewer.tsx`).

### F6. Text fields in the preview
Type: gap
The preview step says "Tekstvelden in het rapport kun je hier invullen; ze worden opgeslagen als onderdeel van het rapport" (`Reports.json` `preview.intro`). See also `roqua/doc/release_notes/2025-03-11-textvars-renderedblocks-rapporten.md`. The page should say who fills these fields in, and that they are stored with the report and printed.

### F7. Candidate feature page
Type: structure
A report's life spans several parts of the system:
- admin: report templates, default visibility, time period, linked questionnaires and afdelingen;
- EPD: create, print, delete;
- cliëntportaal: the client reads it;
- integrations: ONS archive.

That fits a feature page "Rapporten" under `docs/features/`. This screen page would then keep only the wizard steps and the report page.

### F8. Language
Type: language
- Button labels are written in title case: "Voorbeeld Bijwerken", "Rapport Aanmaken", "Opnieuw Genereren". The UI says "Voorbeeld bijwerken", "Rapport aanmaken" and "Opnieuw genereren" (`roqua/config/locales/epd_area/reports.nl.yml`, `common/helpers.nl.yml:6`).
- "rapportage functionaliteit" should be one word.
- CONTEXT.md says to avoid calling reports a "brief" ("De Phamous brief", line 9), and to say "cliënt" instead of "patiënten".
- Raw `<ul class="hints">` HTML.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/dossier_reports0.png` | Old timeline with the dark icon sidebar and "Inlogcodes beheren" | outdated: old frame and overview; the entry point is now Menu > Rapporten | none (scenario commented out in `spec/features/screenshots/epd_spec.rb:290-322`) |
| `/screenshots/dossier_reports1.png` | Old Rails form with an empty "Rapporttemplate" select | outdated: old frame; this form is now the secondary path | none (commented out) |
| `/screenshots/dossier_reports2.png` | Old form with Naam, "Ingevulde lijsten" and the preview | outdated: no "Zichtbaar in patientportal" checkbox (`new.html.haml:12`); the wizard replaces this | none (commented out) |
| `/screenshots/dossier_reports3.png` | Old report overlay with Afdrukken, PDF, Opnieuw genereren and a trash button, plus a "Word" notice | outdated: replaced by the new report page (`reports.show.$reportId.tsx`) | none (commented out) |
