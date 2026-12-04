# Uitnodigingstemplates

Page: `src/content/docs/docs/admin/rom_config/invitation_templates.mdx`
Status: rewrite
Reader: A functional admin or ROM coordinator who writes and maintains the email/SMS/letter text that patients and other respondents receive, and decides which templates staff can pick in which protocol and department.

## Purpose
The page should explain what a template controls (subject, email/print text, SMS text, for which respondent types), how staff get to choose it (protocol and department linking), what happens when you change it (versions, existing invitations), and the pitfalls (SMS length, deletion is final in the UI). The current page describes a single-form editor that has been replaced by a tabbed editor with version history, and two of its claims are wrong.

## Findings

### F1. Editor is now tabbed with versions
Type: outdated
Editing a template has four tabs: "Details", "Template", "Protocollen", "Afdelingen" (`app/views/admin/organizations/notification_templates/_header_and_tabs.html.haml:14-20`, `config/locales/admin_area/notification_templates.nl.yml` `tabs`).
- Details: Key (only settable once), Naam, Omschrijving, Respondentsoorten (checkboxes) (`_form.html.haml`).
- Template: "Subject", "Inhoud voor lange/email uitnodigingen", an SMS field "Inhoud voor korte/sms uitnodigingen", live preview for both, a "Help" tab with variables, a "Geschiedenis" link; button "Opslaan" (`versions/new.html.haml`). Every save creates a new version; saving without changes is refused ("Geen wijzigingen gedetecteerd — niet opgeslagen.").
Rewrite the page around these tabs.

### F2. The name is not the email subject
Type: outdated
"De naam wordt tevens gebruikt als onderwerp van de te verzenden email." The subject is a separate field, rendered with template variables (`app/models/notification.rb:51-58`; required when email content is present, `app/models/notification_template_version.rb:10`).

### F3. Respondent types: multiple, and the list depends on the organization
Type: outdated
"kiezen tussen ... de patiënt zelf, de 1e ouder ..., de 2e ouder ... of een leerkracht." Respondent types are checkboxes (several at once, since `doc/release_notes/2023-02-27-uitnodigingstemplates-en-standaardvlaggen.md`) and the options come from the organization's allowed respondent types, e.g. also "Mantelzorger" (`app/models/notification_template.rb:42-46`).

### F4. Protocol linking now has an explicit switch
Type: outdated
The hint "Als je de protocol-selectie leeg laat, wordt deze beschikbaar gesteld voor alle protocollen" is no longer the model. The Protocollen tab has "Toon template alleen voor gekoppelde protocollen". Off: available in all protocols, linked protocols show it as preferred choice. On: only in linked protocols (`notification_templates.nl.yml` `limit_to_protocols_on_explanation` / `_off_explanation`). The list shows "Voor algemeen gebruik" or "Geen (Niet voor algemeen gebruik)" (`notification_templates/index.html.haml:20-28`). Explain the trap: switch on with no protocols linked means nobody can use the template.

### F5. Departments: several, via tab
Type: outdated
"De template is dan enkel voor de geselecteerde afdeling beschikbaar." Templates can be linked to several departments in the "Afdelingen" tab (`notification_template.rb:11-12`). See also departments findings about the reply address.

### F6. List and show page changed
Type: outdated
List: "Nieuwe uitnodigingstemplate", columns Naam (+omschrijving), Gekoppelde protocollen, Respondentsoorten; no "Bewerk" or trash in the list (`index.html.haml`). Clicking a name opens a show page with summary, email/print preview with From/To/Subject, SMS preview, "Voorbeeld afdrukken", "Voorbeeld downloaden", "Bewerk" and a trash icon (`show.html.haml`). The button "Maak een nieuwe uitnodiging" does not exist.

### F7. Changing a template does not change invitations already created
Type: why
A notification is bound to the template version that was current when it was created (`app/use_cases/notifications/create.rb:34`, rendering uses that version in `notification.rb:54, 66-67`). So reminders for invitations already sent keep the old text. Admins fixing a typo need to know this.

### F8. Deleting is final in the UI
Type: why
The trash icon makes the template inactive (`notification_templates_controller.rb:67-75`), the list only shows active templates (`notification_templates_controller.rb:5-7`) and there is no restore action. Existing notifications keep working. Warn before deleting; suggest unlinking from protocols instead if unsure.

### F9. SMS limits
Type: gap
SMS text max 160 characters for invitation and reminder, no HTML; the preview notes the length is approximate because patient data varies (`config/locales/models/notification_templates.nl.yml` errors, `notification_templates.nl.yml` `sms_length_approximate`). Explain that the email field is also used for printed letters ("E-mail / print").

### F10. Related settings not linked
Type: gap
Sender name/address, reply address, footer and "Link in uitnodigingen" (own website redirect) are set under Organisatie → E-mail (`doc/release_notes/2026-09-24-link-in-uitnodigingen-via-eigen-website.md`). Protocols have a bcc field "Uitnodigingen worden ook als bcc verstuurd naar" (`config/locales/models/protocol.nl.yml`). Link to these; readers looking at invitation text often want them.

### F11. Language
Type: language
"Klik op de het prullenbak icoontje" (double article, twice). "hoofding" is Flemish, use "kop". "Door een protocol de specificeren" should be "te specificeren". "Hulp bij template" heading no longer exists; it is the "Help" tab.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/uitnodigingen.png` | Old navbar, list with Omschrijving, Gekoppelde protocollen, Afdeling, Soort, Bewerk/trash | outdated: sidebar layout, columns now Naam/Gekoppelde protocollen/Respondentsoorten, no row actions | `spec/features/screenshots/admin_spec.rb` |
| `/screenshots/uitnodigingen2.png` | Old single-form editor with Naam, Subject, Template, Soort | outdated: replaced by tabs Details/Template/Protocollen/Afdelingen with SMS field and preview | `spec/features/screenshots/admin_spec.rb` (visits the edit path, which now shows the Details tab only; the spec needs a step for the Template tab) |
