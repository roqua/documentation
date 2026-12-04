# Client respondent login

Page: `src/content/docs/docs/epd/client-portal-login.mdx`
Status: update
Reader: A behandelaar who wants to give a client a password account, so the client can see earlier invullingen and reports. Also a beheerder deciding whether to switch this on.

## Purpose
The page should explain why there are two ways to log in. The code only allows filling in. A password with approval also allows viewing. It should also explain who may set it up, what the client then sees, and what the approval step protects against. The steps are mostly right. The page wrongly suggests any respondent can get an account, misses the per-medewerker right and the newer buttons, and only apologises for the complexity instead of explaining it.

## Findings

### F1. Only the client respondent can get a password account
Type: outdated
Line 20 says to pick "één van de respondenten". The Wachtwoord block only renders when the medewerker has the right and the respondent type is the client (`roqua/frontend/apps/epd/src/routes/$organizationKey.$dossierId/dossier/respondents.$respondentId.manage-login.tsx:74-75`). For a parent or teacher, "Beheer login" shows only the Code block.

### F2. How it is switched on changed
Type: outdated
Line 9 says it is an organisation setting. Since 2026-09-17 either of these is enough:
- the setting "Alle medewerkers kunnen respondenten een account laten aanmaken voor de clientportal" (`roqua/config/locales/admin_area/settings.nl.yml:19`);
- the per-medewerker right "Respondenten een account laten aanmaken voor de clientportal" (`roqua/config/locales/models/professional.nl.yml:31`, `roqua/app/models/professional.rb:106-108`, `roqua/doc/release_notes/2026-09-17-recht-clientportal-account-uitnodigen.md`).

Without either, the description, the comparison table and the Wachtwoord block are hidden.

### F3. "8-cijferige login code"
Type: outdated
The code is 8 hexadecimal characters: digits and the letters a-f, e.g. "18a4 8264" in the screenshots. It is shown with a space, which is stripped at login (`roqua/app/misc/rodauth_client.rb:111-113`). The login page labels it "Login token" (`rodauth_client.rb:57`), while the EPD calls it "Inlogcode". Mention both names.

### F4. Newer buttons not described
Type: gap
The Wachtwoord block now also has:
- "E-mail opnieuw versturen";
- "Verstuur e-mail om wachtwoord opnieuw in te stellen";
- "Authenticator-code verwijderen". This deactivates the account, which then has to be activated again.

(`frontend/apps/epd/src/locales/nl/RespondentEditor.json` `manageLogin`, `roqua/doc/release_notes/2026-11-09-reset_mfa.md`.)

The Code block has "Inlogcode vervangen". After that the old code no longer works, and the respondent needs the new one for every invitation. The page mentions none of this.

### F5. Why two ways to log in
Type: why
Replace the apology on line 15 with the reason the UI already gives: the code is the fast way but only allows filling in; a password plus approval is safer and also allows viewing earlier invullingen and reports (`manageLogin.description` and the table in `manage-login.tsx:91-127`). Explain the activation step: the medewerker confirms that the account belongs to the right person before the client can see any results. Without that step, anyone who intercepted the invitation mail could create the account.

### F6. Two-factor: optional in code, required in practice
Type: outdated
Line 32 says the respondent "moet" set up 2FA. The login code treats 2FA as optional (`rodauth_client.rb:69`). The "Respondent login activeren" button only appears once the password and the authenticator are both set (`manage-login.tsx:194-195`), so in practice it is required before approval. Recovery codes are also enabled (`rodauth_client.rb:20`). State it that way.

### F7. What the client sees after activation
Type: gap
The page ends with "kan gebruik maken van de login features". Say what those are. The cliëntportaal shows (`roqua/frontend/apps/client/src/routes/portal/index.tsx:81-117`):
- "Vragenlijsten die je nu kunt invullen", which includes lists on own initiative;
- "Lopende protocollen". The client can stop an automatic protocol from here (`routes/portal/protocol_subscriptions.$protocolSubscriptionId.stop.tsx`). That is a consequence medewerkers should know about.
- "Jouw rapporten", only reports marked "Zichtbaar in patiëntportal";
- "Recente uitkomsten".

### F8. Candidate feature page
Type: structure
This flow crosses admin (setting or right), EPD ("Beheer login") and the client's side (mail, password, 2FA, portal). It also has no screen page of its own for the portal. It fits a feature page "Cliëntportaal". This screen page would then describe only the "Beheren van inlogmogelijkheden" screen.

### F9. Language
Type: language
- The title "Client respondent login" is English.
- Typos: "organizatie" (twice, line 9) and "patient" (line 11).
- "die hun hebben ingevuld" should be "die ze hebben ingevuld"; "toegediend krijgen" is the wrong word.
- The page mixes "u" and "je".
- The portal has four names: the docs say "cliënten portaal", and the UI uses "clientportal", "RoQua Clientomgeving" and "patiëntportal". Pick one and note the others.
- The URL https://rom.roqua.nl/client/login matches the default production host (`roqua/config/application.rb:34-45`, rodauth prefix `/client`). Organisations with their own domain may use a different one; unverified.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/client_portal_login.png` | "RoQua Clientomgeving" login with "Login token", "Wachtwoord", "Login", "Wachtwoord vergeten?" | ok: `client_area/common.nl.yml`, `rodauth.nl.yml` (`login_button`, `reset_password_request_link_text`) | none |
| `/screenshots/client_portal_navbar.png` | Dossier card with pencil and refresh icons | ok: `app/javascript/components/CurrentDossierInfo/EditButton.tsx` links to `/dossier` | none |
| `/screenshots/client_portal_manage_dossier.png` | Dossiergegevens with one client respondent, "Beheer login" | ok: `dossier/index.tsx` | none |
| `/screenshots/client_portal_manage_login_1.png` | Beheer login: no e-mail, disabled invite button | ok: `manage-login.tsx`, `RespondentEditor.json` `noEmail` | none |
| `/screenshots/client_portal_login_1.png` | "Stel wachtwoord in" page | ok: `app/views/client/passwords/index.html.haml` | none |
| `/screenshots/client_portal_login_2.png` | TOTP setup with secret, provisioning URL and QR code | ok: `app/views/client/rodauth/otp_setup.html.erb`; it shows a full secret from rom.roqua.eu (a dev host), so crop it | none |
| `/screenshots/client_portal_manage_login_2.png` | Ready to activate: "Respondent login activeren" | outdated: once password and authenticator are set, the reset-password and "Authenticator-code verwijderen" buttons also show (`manage-login.tsx:205-221`) | none |
| `/screenshots/client_portal_manage_login_3.png` | Activated, with the line "Wachtwoord reset aangevraagd. (respondent)" | outdated: that status line no longer exists (`AccountStatus` in `manage-login.tsx`), and the reset and remove-authenticator buttons are missing | none |
