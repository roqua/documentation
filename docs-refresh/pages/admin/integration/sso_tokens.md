# Single sign-on tokens

Page: `src/content/docs/docs/admin/integration/sso_tokens.mdx`
Status: update
Reader: A technical/functional admin who sets up or replaces the link that lets EPD users (or clients via a portal) open RoQua without logging in separately.

## Purpose
The page should explain what an SSO token is (the shared secret the EPD uses to sign login URLs), what each login right and authentication method means, what happens on first login of a user/patient, and that revoking breaks access immediately. Today it is a copy of the API token page and lists an option that no longer exists.

## Findings

### F1. Menu label differs
Type: structure
The menu item is "Authenticatietokens" (`config/locales/admin_area/navigation.nl.yml` `sso_tokens`), the page title "Single sign-on tokens". Align them (the button inside is "Nieuw SSO-token").

### F2. Rights changed
Type: outdated
The screenshot shows "Inloggen op de admin-interface"; only "Inloggen op de EPD-interface" and "Inloggen op de cliënten-interface" exist (`config/locales/admin_area/sso_tokens.nl.yml` `rights`). Describe both.

### F3. "Authenticatie methode" not documented
Type: gap
The form has "Authenticatie methode" with `authmac` (default) or `epic` (`sso_tokens/new.html.haml:8`, `app/logic/authenticators.rb:4-8`). Say which EPDs use which, or that RoQua advises.

### F4. Revoke has no confirmation and takes effect at once
Type: why
"Intrekken" in the list submits immediately without a confirm dialog (`app/views/admin/organizations/sso_tokens/index.html.haml:32-35`). After that, EPD users can no longer open RoQua through that link. Warn: first configure the new token in the EPD, check "Laatste gebruik" on the new one, then revoke the old one. Several tokens per organization are normal ("Some organizations log in from several systems", `app/controllers/epd/sessions_controller.rb:83-84`).

### F5. Short secrets warning
Type: gap
Old tokens with a secret shorter than the minimum show a red warning icon with "Te kort! Vervang deze code ..." (`index.html.haml:23-26`, `sso_tokens.nl.yml` `secret_too_short`). Explain the replacement procedure.

### F6. No IP filter on SSO tokens
Type: why
Unlike API tokens there is no IP-filter field. EPD logins are restricted by the organization-wide "IP-filter EPD en Admin" (`app/controllers/epd/sessions_controller.rb:78`). Link to it.

### F7. Language
Type: language
"rechstreeks" should be "rechtstreeks". The second paragraph ("wat de acties zijn die met die sleutel gedaan mogen worden") is copied from the API page; for SSO these are login paths ("loginpaden").

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/admin_sso_tokens_index.png` | Old navbar, list with masked secret, authmac, "Intrekken" | outdated: layout; columns still match | `spec/features/screenshots/admin_sso_tokens_spec.rb` |
| `/screenshots/admin_sso_tokens_new.png` | Old form with three rights incl. "Inloggen op de admin-interface" | outdated: admin-interface right removed; layout | `spec/features/screenshots/admin_sso_tokens_spec.rb` |
| `/screenshots/admin_sso_tokens_created.png` | Old "SSO-token voor ... aangemaakt" with secret | outdated: layout | `spec/features/screenshots/admin_sso_tokens_spec.rb` |
| `/screenshots/admin_sso_tokens_revoked.png` | Old list with struck-through revoked token | outdated: layout; revoked rows now show "Ingetrokken" | `spec/features/screenshots/admin_sso_tokens_spec.rb` |
