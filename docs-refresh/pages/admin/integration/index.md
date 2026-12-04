# Integratie

Page: `src/content/docs/docs/admin/integration/index.mdx`
Status: update
Reader: A technical/functional admin connecting the organization's EPD or other systems to RoQua, or checking why a link fails.

## Purpose
The index should give a map of all integration screens: how staff get into RoQua from the EPD (SSO), how other systems call RoQua (API), how results flow back to the EPD (ORU), where patient data comes from (Dossierbronnen), and who may connect from where (IP-filter). It should say which of these the admin manages and which RoQua manages. Today it describes only API and SSO tokens.

## Findings

### F1. The group has six screens, the page mentions two
Type: gap
Menu "Integratie" (`app/views/layouts/_admin_redesign_sidebar.html.haml:54-61`): "Authenticatietokens", "API-tokens", "Certificaten" (RoQua staff only), "Dossierbronnen", "ORU-koppeling", "IP-filter EPD en Admin". None of the last four has a doc page. Dossierbronnen shows where patient data comes from and when the link last worked; setting it up is done by RoQua Support (`doc/release_notes/2026-08-26-dossierbronnen-admin.md`). ORU-koppeling shows whether results reach the EPD (`doc/release_notes/2026-08-28-oru-koppeling-pagina.md`); the ORU migration procedure currently sits on settings.mdx and should move to a new ORU page. IP-filter restricts EPD and admin access by IP ("Zorg er ook voor dat u uzelf niet buitensluit", `config/locales/admin_area/ip_ranges.nl.yml`).

### F2. Token description is outdated for JWT API tokens
Type: outdated
"Voor de API-tokens is dat waarmee uw applicatie zich authenticeert". API tokens are now HTTP Basic (secret) or JWT (RSA public key, no secret) (`config/locales/admin_area/api_tokens.nl.yml` `authentication_types`). Update the summary.

### F3. Explain the consequences of an SSO login
Type: why
An SSO login from the EPD creates the EPD user if new, creates (or renumbers via `previous_clientid`) the dossier, links the user to the dossier, records an audit entry and triggers a patient data sync (`app/controllers/epd/sessions_controller.rb:70-95`). This explains why EPD users "appear automatically" (users page) and why revoking a token breaks EPD access immediately. Put this on the index or the SSO page.

### F4. Rights
Type: gap
Tokens need the right "Integratie"; Dossierbronnen, ORU-koppeling and IP-filter need "Instellingen" (`api_tokens_controller.rb:70`, `oru_endpoints_controller.rb:96`, `ip_ranges_controller.rb:63`; note the sidebar shows IP-filter with "Integratie" right, `_admin_redesign_sidebar.html.haml:61`, a mismatch to raise with devs).

### F5. Language
Type: language
"authenticeerd" should be "authenticeert". Uses "uw" while other admin pages use "je".

## Screenshots

None
