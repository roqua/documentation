# Eerste gebruik

Page: `src/content/docs/docs/epd/first_use.mdx`
Status: rewrite
Reader: A clinician opening RoQua from the EPD for the first time, wanting to know what to set up before they start measuring.

## Purpose
This page should tell a new user what RoQua already knows about them (from the EPD login), what they can set themselves under "Mijn gegevens en instellingen", and why the department (afdeling) choice matters: it filters protocols and templates and is stored on every questionnaire they prepare. The current page describes a first-use wizard and a top-bar layout that no longer exist, and explains none of the consequences.

## Findings

### F1. There is no first-use prompt any more
Type: outdated
The page says RoQua asks for personal details on first use and then asks for a department. Login now creates or updates the professional from the EPD parameters (`user_firstname`, `user_lastname`, `user_email`) and redirects straight to the overview or a deep link (`app/controllers/epd/sessions_controller.rb:65-122`). Nothing redirects to the preferences page. Rewrite the page as "Je eigen gegevens en afdeling instellen" and drop the first-use framing, or fold it into `epd/index`.

### F2. Path to the preferences page is wrong
Type: outdated
The "preferences_icon" bottom-left / top-right no longer exists. The page is reached via "Menu" → "Mijn gegevens en instellingen" (`frontend/apps/epd/src/components/PageHeader/NavigationMenu.tsx:59-67`, `frontend/apps/epd/src/locales/nl/PageHeader.json:6`). The menu entry is not called "Mijn gegevens". Remove the `<Icon name="preferences_icon">` references.

### F3. Form fields and button changed
Type: outdated
Current page "Persoonlijke gegevens medewerker" has two blocks: "Persoonlijke informatie" (Voornaam, Achternaam, E-mail, Telefoonnummer) and "Voorkeuren" (Taal; E-mailvoorkeuren: "Ontvang een e-mail wanneer een vragenlijst die ik heb klaargezet wordt ingevuld") (`frontend/apps/epd/src/routes/$organizationKey.$dossierId/preferences.tsx:85-150`, `locales/nl/Preferences.json`). The submit button reads "Wijzigingen opslaan" / "Opgeslagen", not "Medewerker updaten" (`components/forms/TanstackSubmitButton.tsx:19-20`, `locales/nl/common.json:68-72`).

### F4. Department is no longer chosen in a top bar
Type: outdated
In the React screens the department is set with the "Toon afdeling" filter on "Nieuwe meting" (`frontend/apps/epd/src/features/Measure/Choose/Filters.tsx:19-50`). Changing it saves to your profile ("Je afdeling is opgeslagen voor volgende bezoeken", `locales/nl/common.json:91-95`, `hooks/useTeam.ts`). A top-bar dropdown only remains on old Rails pages when the organization setting `deprecated_team_selector_visible` is on (`app/views/layouts/_navbar.html.haml:15-16`). The filter is hidden when the organization has no departments (`Filters.tsx:29-32`).

### F5. Explain why the department matters
Type: why
The page says only that the choice is saved. It does not say what it changes:
- It filters the protocol list on "Nieuwe meting" (`features/Measure/Choose/functions.ts`, `applyFiltersToProtocol`).
- Some organizations require it: with `require_team_when_selecting_questionnaire` no protocols are shown until a department is chosen ("Kies eerst een afdeling", `features/Measure/Choose/index.tsx:93-99`).
- It pre-filters invitation templates (`features/Notifications/ChooseNotificationTemplate.tsx:33`).
- It is stored on each response and non-response you create (`team ||= current_user.team` in `app/graphql/mutations/fill_out_request_create.rb:58`, `fill_out_session_create_direct.rb:22`, `non_response_create.rb:30`) and exported as `<quest>_location` (`app/models/data_export/response_details.rb:20`). So a wrong department ends up in the research and management data.
The tip "select the department where the client you have open is treated" is the right advice; the page should say it is because of this data effect.

### F6. Name and e-mail come from the EPD
Type: why
Professionals are created from EPD login parameters (`sessions_controller.rb:66-72`). The reader should know what the name and e-mail are used for (letters and invitation templates, the "requester" e-mail when a filled-out-notification is on, `app/jobs/fill_out_request_callback_job.rb:65-78`) and whether edits survive the next EPD login (unclear from code; `Professionals::FindOrCreate` not checked).

### F7. Missing: the "notify me when filled out" preference
Type: gap
The checkbox "Ontvang een e-mail wanneer een vragenlijst die ik heb klaargezet wordt ingevuld" sends the requester a mail when a fill-out request is finished, only if an e-mail is filled in (`app/jobs/fill_out_request_callback_job.rb:96-101`). Worth one paragraph; it is the main reason to fill in your e-mail here. Also the "Taal" preference.

### F8. Language
Type: language
"wordt je gevraagd" should be "word je gevraagd" (lines 12, 28). "ten alle tijde" should be "te allen tijde". "voorkeuren scherm" should be "voorkeurenscherm". "RoQua interface" twice. Tip uses a raw `<ul>` inside `:::tip`.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/eerste_gebruik_1.png` | Old preferences form with left icon sidebar, top "Afdeling" dropdown, user-gear icon, "Medewerker updaten" | outdated: no left sidebar or gear icon; fields and button changed (`preferences.tsx`, `TanstackSubmitButton.tsx`) | none |
| `/screenshots/eerste_gebruik_2.png` | Old empty timeline with "Afdeling" dropdown circled and "Inlogcodes beheren" | outdated: header is now `PageHeader` with "Nieuwe meting" and "Menu"; no top-bar department dropdown in React screens | none |
