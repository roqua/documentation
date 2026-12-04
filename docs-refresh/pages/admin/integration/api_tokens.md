# API tokens

Page: `src/content/docs/docs/admin/integration/api_tokens.mdx`
Status: update
Reader: A functional or technical admin who issues credentials to a supplier or internal system that calls the RoQua API (data export download, dossier/response API, FHIR, GraphQL).

## Purpose
The page should help the admin choose the token type, grant the minimum rights, restrict by IP, hand over the credential safely, and know what happens on revoke. It covers creation and revocation, but misses the JWT token type, editing, and the notifications, and mixes in an SSO statement that does not apply.

## Findings

### F1. Two token types: HTTP Basic and JWT
Type: outdated
There is no "Nieuw API-token" button anymore. The list has "Nieuw HTTP Basic-token" and "Nieuw JWT-token" (`app/views/admin/organizations/api_tokens/index.html.haml:5-7`, added 2026-05-06 in #732). A JWT token takes an RSA public key in PEM format and never shows a secret; the calling system signs JWTs with the private key using the consumer_key as `kid`, RS256 or RS512 (`config/locales/admin_area/api_tokens.nl.yml` `jwt_info_text`, `jwt_created_confirmation`, `public_key_hint`). Explain when to prefer JWT (no shared secret to transport).

### F2. IP-filter sentence about SSO is wrong here
Type: outdated
"Bij SSO-koppelingen legt het IP-filter een beperking op voor geldige IP-adressen die mogen inloggen." API tokens are not used for SSO, and SSO tokens have no IP-filter field (`app/views/admin/organizations/sso_tokens/new.html.haml:5-10`). SSO logins are filtered by the organization-wide "IP-filter EPD en Admin" (`app/controllers/epd/sessions_controller.rb:78`). Remove the sentence; empty IP-filter means usable from the whole internet ("Het gehele internet.", `api_tokens.nl.yml` `usable_from_internet`). Say that explicitly as a risk.

### F3. Tokens can be edited; revoke is on the detail page
Type: gap
IP-filter and rights can be changed afterwards with "Bewerk" on the token page; consumer_key and type cannot (`api_tokens_controller.rb:33-40, 55-60`, `_form.html.haml:4`). "Intrekken" is on the detail page with a confirmation, not in the list (`show.html.haml:11-13`). List columns: consumer_key, Authenticatietype, Aangemaakt, Laatste gebruik (`index.html.haml:11-17`). "Laatste gebruik" is the way to find unused tokens to revoke.

### F4. Create, edit and revoke are notified
Type: why
Changes notify the organization's managers ("Account ... just updated an api token ...") and are written to the audit log (`api_tokens_controller.rb:35-37, 44, 73-83`). Mention as a safeguard.

### F5. Rights list and GraphQL caveat
Type: gap
The rights now include FHIR (MedMij) and many "GraphQL:" rights, with the hint "GraphQL is een nieuwere api ... vooral voor intern gebruik" (`api_tokens.nl.yml` `notes_on_rights`, `rights`). Advise granting only what the supplier documents. consumer_key may only contain lowercase letters and underscores (`config/locales/models/api_token.nl.yml` `invalid_consumer_key`).

### F6. Language
Type: language
Title "API tokens" vs menu "API-tokens". "rechstreeks" should be "rechtstreeks". The intro has no text above the first screenshot; start with one sentence on what an API token is for.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/admin_api_tokens_index.png` | Old navbar, "Nieuw API-token", row with "Intrekken" | outdated: two create buttons, Authenticatietype column, no row action | `spec/features/screenshots/admin_api_tokens_spec.rb` |
| `/screenshots/admin_api_tokens_new.png` | Old form: consumer_key, IP-filter, rights | outdated: layout and rights list (FHIR put, GraphQL rights) | `spec/features/screenshots/admin_api_tokens_spec.rb` |
| `/screenshots/admin_api_tokens_created.png` | Old "API-token voor ... aangemaakt" with secret | outdated: layout (card with yellow warning) | `spec/features/screenshots/admin_api_tokens_spec.rb` |
| `/screenshots/admin_api_tokens_revoked.png` | Old list with struck-through revoked token | outdated: revoked rows now greyed, revoke happens on detail page | `spec/features/screenshots/admin_api_tokens_spec.rb` |
