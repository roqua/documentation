# Rapporttemplates

Page: `src/content/docs/docs/admin/rom_config/report_templates.mdx`
Status: update
Reader: A functional admin or report designer who builds report templates (Liquid/HTML) that clinicians use to combine questionnaire results into one document, possibly visible to patients in the portal.

## Purpose
The page should explain what a report template is for, how staff pick one, which responses get selected, who can see the resulting report (patient portal), and how to test a template safely. The overall flow on the page is still recognisable, but the create/edit steps, buttons and fields have changed, and the patient-visibility option is missing.

## Findings

### F1. Questionnaire selection moved out of the create form
Type: outdated
"Vervolgens kunnen de vragenlijsten ... worden aangevinkt" before "Rapporttemplate Aanmaken". The create form now only has Naam, Tijdspanne, Teams (if departments exist) and "Extra rapportberekeningen" (`app/views/admin/organizations/report_templates/new.html.haml:10-21`). Questionnaires are managed after creation via the link "%{count} vragenlijsten beheren →" on the edit form (`edit.html.haml:33-36`, `config/locales/admin_area/report_templates.nl.yml:85`), a faster linking flow since `doc/release_notes/2026-03-31-admin-verbeteringen-vraagopmaak.md`. The "Aanpassen" link hint is outdated.

### F2. Edit form has new fields
Type: gap
Edit form: Naam, Key (once; "Bij twijfel, leeg laten. Eenmalig te zetten. Voor api/sso/global-update gebruik."), Template (editor with autocomplete), "Standaard zichtbaar voor patienten in patientportal", Tijdspanne, Teams, Extra rapportberekeningen, Vragenlijsten (`edit.html.haml:16-36`, `config/locales/models/report_template.nl.yml`). The protocol select on the old form is gone; protocols link via the protocol's "Rapporttemplates" tab.

### F3. Patient visibility needs a "why"
Type: why
"Standaard zichtbaar voor patienten in patientportal" decides whether new reports from this template are visible to the patient by default. Explain the consequence (the patient reads the report, including any clinician text) and that clinicians choose visibility when creating a report (`doc/release_notes/2026-09-17-rapport-aanmaken-nieuwe-versie.md`, step 3).

### F4. List and show page changed
Type: outdated
List: "Nieuwe rapporttemplate", columns Naam and Teams, no "Bewerk"/trash in rows (`index.html.haml`). Show page: summary cards (questionnaires, timespan, teams; "Zichtbaar ongeacht welk team gekozen is" when none), preview, "Voorbeeld afdrukken", "Bekijk als formulier" only when the template has form fields, "Bewerk" and a trash icon (`show.html.haml:4-50`). There is no "Voorbeeld Downloaden" (Word) button anymore; remove that hint.

### F5. Deleting is final in the UI
Type: why
Trash makes the template inactive and it disappears from the list (`report_templates_controller.rb:6-8, 76-79`); there is no restore. Warn before deleting.

### F6. Link to the EPD side
Type: why
Staff now have two flows, "Rapporten" and "Rapporten (nieuw)", where templates are grouped per protocol and filtered by department, and the response preselection is explained to the user (`doc/release_notes/2026-09-17-rapport-aanmaken-nieuwe-versie.md`). Link to the EPD report docs and explain that Tijdspanne and Teams drive that selection/filter. Unsure: the app hint says the protocol link is "momenteel nog niet gebruikt" (`report_templates.nl.yml:91`) while the release note says templates are grouped per protocol in the new flow. Check before writing.

### F7. Help panel headings changed
Type: outdated
"Hulp bij template" is now a "Help" panel with groups such as "Persoonsgegevens", "Demografie voor scoreberekeningen", "Individuele antwoorden en scores", "Antwoorden als tabel", "Schaalscores als tabel", "Grafieken", "Overige", "Codeboeken" (`report_templates.nl.yml:12-27`). The demographics group carries an important warning (demographic age/gender are for norm scores only, use `patient.xyz` for addressing). Worth surfacing.

### F8. Language
Type: language
"Klik op de het prullenbak icoontje" (double article). "outcome" untranslated (use "uitkomsten"). "medewerker" should be "medewerkers" in line 9. Button names quoted with wrong capitalisation ("Rapporttemplate Updaten"); actual is "Rapporttemplate updaten" (`spec/features/screenshots/admin_spec.rb:105`). "alvorens" is formal; use "voordat".

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/reports.png` | Old navbar, list with Protocol column and Bewerk/trash | outdated: columns Naam/Teams, no row actions | `spec/features/screenshots/admin_spec.rb` |
| `/screenshots/reports_new.png` | Old create form with questionnaire picker and Protocol select | outdated: create form has no questionnaire picker or protocol | `spec/features/screenshots/admin_spec.rb` |
| `/screenshots/reports_update.png` | Old edit form with plain textarea, Protocol, inline questionnaire tags, help accordion | outdated: new editor, Key, patient-visibility checkbox, questionnaire link | `spec/features/screenshots/admin_spec.rb` |
| `/screenshots/reports_view.png` | Old preview with "Voorbeeld downloaden", "Alle templates", "Template bewerken" | outdated: summary cards, no download, actions in header | `spec/features/screenshots/admin_spec.rb` |
