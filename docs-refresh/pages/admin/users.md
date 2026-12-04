# Gebruikers

Page: `src/content/docs/docs/admin/users.mdx`
Status: update
Reader: A functional admin who invites colleagues to the Beheermodule, decides which rights they get, resets lost 2FA, and grants EPD staff extra rights.

## Purpose
The page should help an admin decide which rights to give whom (least privilege), understand the consequences of each right, and handle the MFA-reset request safely. The base is good (the phishing warning is exactly the right kind of "why"), but the admin rights list is half empty, one key claim about rights is wrong, the EPD rights list is outdated, and inviting a new admin user is not described at all.

## Findings

### F1. Claim that the user-rights right grants everything is wrong
Type: outdated
"Wanneer een gebruiker rechten van gebruikers mag beheren, kan diegene automatisch bij alles". The right "Admingebruikers" (`account_memberships`) does not imply other rights. Someone with it can only grant or remove the rights they hold themselves; rights they do not hold are preserved on the target (`app/use_cases/account_organization_memberships/update.rb:32-40`, checkboxes disabled in `app/views/admin/organizations/account_memberships/edit.html.haml:23-37`). Only "Alle rechten" can grant everything. Rewrite this bullet.

### F2. Fill in the admin rights list
Type: gap
Labels from `config/locales/models/rights.nl.yml`, effect from the controllers' `require_right` and the sidebar:
- **Alle rechten (ook nieuwe rechten in de toekomst)**: everything, including rights added later.
- **Admingebruikers**: invite/remove admin users and edit their rights (only rights you hold yourself), remove MFA of single-organization accounts (`account_memberships_controller.rb:61`, `app/use_cases/accounts/remove_mfa.rb:26-41`).
- **Data Exports**: Nachtelijke CSV export, SQLite export, Aangevraagde Exportbestanden, dossier "Exporteren" (`data_exports_controller.rb:53`, `sql_exports_controller.rb:23`, `export_files_controller.rb:60`).
- **Gegevensverwijderverzoeken**: Verwijderverzoeken page.
- **Dossiers omnummeren/samenvoegen**: renumber or merge dossiers.
- **Dossiers**: internally managed dossiers, dossier import, "Uitnodigen in bulk", "Automatische protocollen in bulk starten" (`dossiers_controller.rb:83`, `fill_out_request_bulk_actions_controller.rb:111`, `protocol_subscription_bulk_actions_controller.rb:65`).
- **E-mailfouten**: E-mailfouten page.
- **E-mailconfiguratie**: Organisatie → E-mail (`email_settings_controller.rb:29`).
- **EPD-gebruikers**: edit EPD users and their rights (`professionals_controller.rb:26`).
- **Protocollen**: protocols, measurements, questionnaires in measurements, auto protocols, prefillers, actions after fill-out (`protocols_controller.rb:171`, `response_prefillers_controller.rb:86`, `response_callbacks_controller.rb:95`).
- **Responses importeren**: menu item "Response Import Bestanden" (sidebar line 52; note the controller itself checks "Instellingen", `response_import_files_controller.rb:42`, worth flagging to devs).
- **Instellingen**: Instellingen, Contactgegevens, Clientportaal, Organisatie archiveren, Aanmeldpaginas, Extra dossiergegevensvelden, Dossierbronnen, ORU-koppeling, IP-filter, release-note recipients (`settings_controller.rb:97`, `contact_details_controller.rb:26`, `self_registration_pages_controller.rb:121`, `ip_ranges_controller.rb:63`, `release_note_subscribers_controller.rb:32`).
- **Integratie**: Authenticatietokens, API-tokens (`sso_tokens_controller.rb:47`, `api_tokens_controller.rb:70`).
- **Afdelingen**: Afdelingen (`teams_controller.rb:62`).
- **Templates**: Uitnodigingstemplates, Rapporttemplates (`notification_templates_controller.rb:120`, `report_templates_controller.rb:94`).
Without any right you see Overzicht, Statistieken, Release notes and Vragenlijstoverzicht (no `require_right` on those). The doc's "Gebruikersrechten toekennen", "Responses importeren" and "Gegevensverwijderverzoeken" names differ from or are missing in the current list.

### F3. Inviting an admin user is missing
Type: gap
Flow: "Admin-gebruikers" → "Uitnodigen" → email address → the person gets an email (new account or "added to organization") and you land on the rights form (`account_memberships_controller.rb:10-19`, `app/use_cases/account_organization_memberships/invite_by_email.rb`). New memberships start without rights. An organization can restrict invites to certain email domains (`app/use_cases/account_organization_memberships/create.rb:42-52`; the error text there is English). Removing a user: "Verwijderen" on the edit page.

### F4. Rights changes are notified and logged
Type: why
Every rights change sends an email to the user and to the organization's account managers, and is written to the audit log (`update.rb:20-26, 43-56`). Same for MFA removal (`remove_mfa.rb:10-13`). Mention this: it is a safeguard and explains the emails people receive.

### F5. MFA removal limits
Type: outdated
The "MFA verwijderen" button only shows when the account has MFA configured (`edit.html.haml:8-9`). It only works for accounts that belong to your organization alone; for multi-organization accounts RoQua must do it (`remove_mfa.rb:28-41`, `doc/release_notes/2026-10-02-mfa-verwijderen-met-accountbeheer.md`). RoQua calls the user on their registered phone number before resetting (`doc/release_notes/2026-11-25-telefoonnummer-account.md`); suggest admins do the same independent verification.

### F6. EPD rights list is outdated
Type: outdated
"Alle rechten" no longer exists for EPD users (removed in 894809f6e9, 2026-09-07). Current rights (`app/models/professional/has_rights.rb:6-11`, labels `config/locales/models/professional.nl.yml:27-31`): "Ingevulde vragenlijsten aanpassen", "Ingevulde vragenlijsten verwijderen", "Toegang tot testtools" (EPD menu "Test-hulpmiddelen" → "Labuitslagen", `frontend/apps/epd/src/components/PageHeader/TestingToolsSubMenu.tsx`), "Respondenten een account laten aanmaken voor de clientportal" (works alongside the organization setting, `doc/release_notes/2026-09-17-recht-clientportal-account-uitnodigen.md`). The note about the old "coördinator" role mapping to "Alle rechten" is now wrong.

### F7. EPD users list UI changed
Type: outdated
No "Bewerk" buttons: click the username. Search box ("gebruikersnaam of naam") with "Zoeken", checkbox "Alleen gebruikers met rechten", sort select (`app/views/admin/organizations/professionals/index.html.haml:4-11`, `doc/release_notes/2026-09-07-professionals-rights-filter.md`). Edit form: Voornaam, Achternaam, E-mail, Mobiele telefoonnummer, Rechten (`edit.html.haml:12-24`).

### F8. Consequences of EPD rights
Type: why
"Ingevulde vragenlijsten aanpassen/verwijderen" change research data after the fact. Say what happens in the data export and ORU (changed values are re-exported; deleted responses disappear) and that these rights should be given to few people. Check with the EPD-module docs before writing; I did not trace this in code.

### F9. Structure
Type: structure
Admin users and EPD users are two menu items under "Gebruikers" (`_admin_redesign_sidebar.html.haml:63-65`). Either keep one page with two clear sections whose headings match the menu labels, or split into two pages. The page has no screenshots although `gebruikers.png` and `gebruikers2.png` are generated by `spec/features/screenshots/admin_spec.rb:138-158` and exist in `public/screenshots/` unused.

### F10. Language
Type: language
"emailadres" vs "e-mailadres", "verifieren" should be "verifiëren", "patient" should be "patiënt", "1 account" in prose. "MFA" and "tweede authenticatiefactor" and "authenticator-app" used side by side; pick one term and link to the glossary.

## Screenshots

None
