# Non-respons

Page: `src/content/docs/docs/epd/measure/measurements/non-respons.mdx`
Status: update
Reader: A clinician whose organization reports ROM response rates and who must record why a client was not measured.

## Purpose
The page should explain why you record non-response (it explains gaps in ROM data and counts in reporting), which of the two routes to use, what the reason codes are, and what ends up in the export. It states the purpose in one line but omits the two-route distinction, the "other reason" field, and editing afterwards.

## Findings

### F1. Two routes, two reason groups
Type: why
This button on a measurement records "Patiënt is niet benaderd voor de ROM meting, omdat:" reasons (`frontend/apps/epd/src/features/FillOutWizard/CreateNonResponse/index.tsx:29-33`, `models/non_response.ts:17-31`). Removing pending lists on "Klaargezette vragenlijsten beheren" records "Patiënt is wel benaderd ..., maar:" reasons (`features/Timeline/PendingResponses/RemovalButton.tsx:58-62`). The page mentions only one route and does not say which to use when. This is the main decision and should lead the page, ideally on a feature page "Non-respons registreren" that both screens link to.

### F2. "Andere reden" text field not mentioned
Type: gap
Below the reasons is "Toelichting overige reden", only enabled for "Andere reden, namelijk:" (`CreateNonResponse/index.tsx:63-77`, `locales/nl/FillOutWizard.json:104`). A reason is required ("verplicht" validation, `CreateNonResponse/hooks.ts:25-31`).

### F3. What ends up in the data
Type: why
"Ze komen dan in de data-export terecht" is true but thin. Each non-response stores reason code, group and text, exported with `reden_non_respons`, `reason_code`, `reason_option`, `reason_other` and timestamp = "Datum meting" (`app/models/data_export/non_response_serializer.rb:1-17`). The codes follow the SBG list (`app/models/non_response.rb:1, 16-33`). Your department is stored with it (`app/graphql/mutations/non_response_create.rb:30`). The selected questionnaires are linked to the non-response so the reader sees which lists it covers.

### F4. Viewing, editing and deleting afterwards
Type: gap
The timeline shows "Non-respons geregistreerd"; opening it shows a page where you can change the reason and date or delete it (`routes/$organizationKey.$dossierId/non_responses.show.$nonResponseId.tsx:40-130`, release note `2025-04-29-zoekfunctie-non-response-dossiergegevens.md`). Readers who picked the wrong reason need this.

### F5. After saving
Type: gap
After "Non-respons aanmaken" you return to the overview with the message "De reden non-respons werd opgeslagen." (`CreateNonResponse/hooks.ts:61-66`, `FillOutWizard.json:107`). Not stated on the page.

### F6. Language
Type: language
"Datum Meting" vs UI "Datum meting" (`FillOutWizard.json:105`). "hij of zij"; use "de cliënt". "ROM meting" is how the UI writes it; standard spelling is "ROM-meting", decide once. Button "Non-Respons" in the UI vs "Non-respons" in the title; quote the UI label when referring to the button.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/epd/measure-nonresponse.png` | Non-response form in two-column layout, reasons, "Datum meting", "Non-respons aanmaken" | outdated: since Feb 2026 the form uses card fieldsets with legends "Vragenlijsten" and "Non-respons" and always shows the "Toelichting overige reden" textarea (commit `42d317364f`, `CreateNonResponse/index.tsx:38-90`) | none |
