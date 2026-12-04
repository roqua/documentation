# Beheermodule

Page: `src/content/docs/docs/admin/index.mdx`
Status: rewrite
Reader: A new functional admin or ROM coordinator who just got an invitation email and wants to know how to log in and what the Beheermodule is for.

## Purpose
The landing page should say what the Beheermodule is (configuration of ROM for the whole organization, as opposed to the EPD-module where staff work in one dossier), who uses it, how access and rights work, and how the menu is organised. Today it only covers first login and 2FA, so it gives no map of the module and no link to the screen pages.

## Findings

### F1. Docs structure does not match the current admin menu
Type: structure
The app sidebar was regrouped on 2026-08-25 (`doc/release_notes/2026-08-25-nieuwe-indeling-admin-navigatie.md`). Current groups and labels (`app/views/layouts/_admin_redesign_sidebar.html.haml:25-72`, labels in `config/locales/admin_area/navigation.nl.yml`):
- Top, no group: "Overzicht", "Statistieken", "Release notes".
- "Dossiers": "Dossiers" (only when internally managed dossiers are enabled, line 31), "Uitnodigen in bulk", "Automatische protocollen in bulk starten", "Dossiers omnummeren/samenvoegen", "Verwijderverzoeken", "E-mailfouten".
- "ROM-config": "Vragenlijstoverzicht", "Protocollen", "Afdelingen", "Uitnodigingstemplates", "Rapporttemplates", "Aanmeldpaginas", "Extra dossiergegevensvelden".
- "Data": "SQLite export", "Nachtelijke CSV export", "Aangevraagde Exportbestanden", "Response Import Bestanden".
- "Integratie": "Authenticatietokens", "API-tokens", "Certificaten" (RoQua staff only, line 57), "Dossierbronnen", "ORU-koppeling", "IP-filter EPD en Admin".
- "Gebruikers": "Admin-gebruikers", "EPD-gebruikers".
- "Organisatie": "Instellingen", "Contactgegevens", "E-mail", "Clientportaal", "Organisatie archiveren".

The docs instead have: Overzicht, ROM-config, Data-exports, Instellingen, Integratie, Gebruikers, Overig (Dossiers omnummeren, Medo, Release notes), Dossiers (last, sidebar order 3080000). There is no "Overig" group in the app anymore. "Data-exports" should become a "Data" group; "Instellingen" belongs under "Organisatie"; "Dossiers omnummeren" belongs under "Dossiers"; "Release notes" is top-level. Mirror the app's groups and order so readers can find a page from the menu label they see.

### F2. Menu labels differ from page titles
Type: structure
- "Single sign-on tokens" vs menu "Authenticatietokens".
- "API tokens" vs "API-tokens".
- "Vragenlijstenoverzicht" vs "Vragenlijstoverzicht".
- "Data-exports" vs "Nachtelijke CSV export".
- "Dossiers omnummeren" vs "Dossiers omnummeren/samenvoegen".
- "Gebruikers" (one page) vs two menu items "Admin-gebruikers" and "EPD-gebruikers".
Use the menu label as the page title.

### F3. Many admin screens have no page at all
Type: gap
No doc page exists for: Statistieken, Uitnodigen in bulk, Automatische protocollen in bulk starten, Verwijderverzoeken, E-mailfouten, Aanmeldpaginas, Extra dossiergegevensvelden, SQLite export, Aangevraagde Exportbestanden, Response Import Bestanden, Dossierbronnen, ORU-koppeling, IP-filter EPD en Admin, Contactgegevens, E-mail, Clientportaal, Organisatie archiveren. Of these, ORU-koppeling (migration steps currently sit on settings.mdx), Contactgegevens (major release note `2026-10-08-contactgegevens.md`, mandatory contacts), the bulk actions and E-mailfouten are the most used. Prioritise those.

### F4. Landing page explains login only, not the module
Type: why
Add: what the Beheermodule is for, the difference with the EPD-module, that what you can see depends on your rights per organization (menu items you lack the right for are hidden entirely, `app/helpers/admin/area_helper.rb:45-47`, so a missing menu item means "ask someone with Admingebruikers rights"), and that one account can manage several organizations via the organization switcher at the top of the sidebar (`_admin_redesign_sidebar.html.haml:4-20`).

### F5. Account menu is not documented
Type: gap
The user menu under your email address has "Wachtwoord veranderen", "MFA configureren", "Telefoonnummer" and a NL/EN language switch (`app/views/layouts/_admin_redesign_user_menu.html.haml:8-20`). The phone number exists so RoQua can call you before resetting lost 2FA (`doc/release_notes/2026-11-25-telefoonnummer-account.md`). That is the "why" that belongs next to the 2FA section, together with the fact that an admin with "Admingebruikers" rights in your organization can remove your MFA, but only RoQua can when your account belongs to several organizations (`app/use_cases/accounts/remove_mfa.rb:26-41`).

### F6. Login methods are an organization setting
Type: gap
The note about central login is vague. Allowed admin login methods are chosen per organization under Instellingen → "Toegestane inlogmethoden" (`app/views/admin/organizations/settings/show.html.haml:25-31`), and an organization can restrict invitations to certain email domains (`app/use_cases/account_organization_memberships/create.rb:42-52`). Mention both and link to the settings and users pages.

### F7. Language
Type: language
Typo "sommmige". Spelling "twee-staps-verificatie" vs app "tweestapsverificatie"/"MFA". Uses "u" while most other admin pages use "je"; the newer app texts and release notes use "je". Pick "je" for the whole admin manual.

## Screenshots

None
