# Afdelingen

Page: `src/content/docs/docs/admin/rom_config/departments.mdx`
Status: update
Reader: A ROM coordinator who wants each team of clinicians to see only their own protocols and invitation templates, and possibly a team-specific reply address on invitation emails.

## Purpose
Departments are a filter, plus a source for the `_location` export column and the email reply address. The page already explains the filter purpose and the pitfall that users can switch departments freely, which is good "why" content. It needs corrections on the email address (it is a reply-to, not a sender), on how many departments a template can have, and on where linking happens now.

## Findings

### F1. "Afzenderadres e-mails" is used as Reply-To, not as sender
Type: outdated
Invitation emails always go out from the organization sender (`full_sender`); the department address only becomes the Reply-To header (`app/use_cases/notifications/send_by_email.rb:25-31, 50-52, 71-73`, `app/mailers/mailman.rb:10-13`). Reply-To falls back to the protocol bcc address and then to the organization "Antwoord adres". So the SPAM/domain-authorization warning on the page is wrong; the real effect is "replies from patients go to this address". Rewrite that paragraph. The field label is still "Afzenderadres e-mails" (`config/locales/models/team.nl.yml:12`), which is misleading; worth raising with the devs.

### F2. Which department's address is used
Type: outdated
Page: "Deze uitnodigingstemplate zal dan ... het afzenderadres gebruiken dat is ingesteld bij de afdeling." The address comes from the department attached to the notification, i.e. the department selected by the EPD user when inviting (`send_by_email.rb:7, 71-73`; team passed in `app/use_cases/fill_out_requests/create.rb:44`), not from the template's linked department.

### F3. Templates can be linked to several departments
Type: outdated
"Uitnodigingstemplates kunnen aan 1 afdeling gekoppeld worden." Templates now have many departments via the "Afdelingen" tab (`app/models/notification_template.rb:11-12`, `app/views/admin/organizations/notification_templates/teams/index.html.haml`). Report templates can also be limited to departments ("Teams", `config/locales/models/report_template.nl.yml`).

### F4. Linking happens in tabs, not on the department or settings pages
Type: outdated
Protocols: tab "Afdelingen" on a protocol with "Koppelen"/"Ontkoppelen" (`app/views/admin/organizations/protocols/_protocol_header_and_tabs.html.haml:31`, `protocols.nl.yml` `teams`). Templates: tab "Afdelingen" on a template. The department detail page lists "Gekoppelde protocollen" read-only (`app/views/admin/organizations/teams/show.html.haml:20-39`).

### F5. Button and action labels changed
Type: outdated
"Maak nieuwe afdeling aan" is "Nieuwe afdeling" (`teams.nl.yml` `create_new`). No "Bewerk"/trash in the list: click the name, then "Bewerk" or "Maak inactief" (`teams/show.html.haml:7-12`). Departments are made inactive, not deleted, and can be reactivated with "Maak actief" (`teams_controller.rb:41-56`). The list shows name, sender address and number of protocols (`teams/index.html.haml:11-21`).

### F6. Make the `_location` column reliable
Type: why
The page warns that the selected department is not guaranteed. Point to the setting "Selecteren van vragenlijst mag alleen als er een afdeling is geselecteerd" (Instellingen, `config/locales/admin_area/settings.nl.yml`), which forces a selection. Also state the rule from the app explainer: protocols without departments are visible in all departments; a user can choose not to filter (`protocols.nl.yml` `teams.explainer`).

### F7. Feature-page candidate
Type: structure
Departments touch admin (setup), EPD (filter selector), email (reply-to), and export (`_location`). That is the shape of a feature page under `docs/features/`. Keep this screen page short and move the cross-module story there.

### F8. Language
Type: language
"instellingspagina`s" uses a backtick instead of an apostrophe. "RoQua epd omgeving", "admin omgeving", "email adres" should be "EPD-omgeving", "admin-omgeving", "e-mailadres". "Afdeling Aanmaken" capitalisation; actual button is the simple_form default.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/admin_team_index.png` | Old navbar, "Nieuwe afdeling" highlighted, rows with "Bewerk" and trash | outdated: sidebar layout; rows now link to a detail page, columns sender/protocol count | none |
| `/screenshots/admin_team_new.png` | Old navbar, form Naam + Afzenderadres e-mails | outdated: layout only; fields still the same (`teams/new.html.haml:5-10`) | none |
| `/screenshots/admin_team_invitation_template.png` | Old single-page template editor with "Afdeling" select | outdated: templates now have tabs Details/Template/Protocollen/Afdelingen and multiple departments | none |
| `/screenshots/admin_team_protocol.png` | Old protocol form with "Afdelingen" checkboxes | outdated: departments linked via the protocol's "Afdelingen" tab | none |
