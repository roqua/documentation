# Direct Invullen

Page: `src/content/docs/docs/epd/measure/measurements/direct-invullen.mdx`
Status: update
Reader: A clinician who is with the client right now (interview) or has a completed paper form, and wants the answers in RoQua.

## Purpose
The page should help the reader pick "Interview" or "Overnemen van papier" and know how the choice changes the questionnaire screen, validation and the recorded date, and what ends up in the data (completed by you, on behalf of the respondent). The two options are named, but the effects of the choice are not.

## Findings

### F1. Why: the two options behave differently
Type: why
- "Overnemen van papier" lets you skip required questions, because a paper form may be incomplete, and shows all questions on one page for fast entry. "Interview" validates as normal and shows the questionnaire page by page (`app/graphql/mutations/fill_out_session_create_direct.rb:31, 57-70`).
- Only "Overnemen van papier" asks for "Afnamedatum"; it cannot be in the future (`features/FillOutWizard/CreateDirect/index.tsx:110-118`, release note `2026-08-21-direct_response_in_past.md`). "Interview" uses today.
This is exactly the "which one do I pick" information.

### F2. What ends up in the data
Type: why
The answers are stored as the respondent's (e.g. patient), with you as the completer and your department on the response (`fill_out_session_create_direct.rb:21-31`). The export carries `<quest>_compl_by` (your EPD id) and `<quest>_date` (the chosen date) (`app/models/data_export/response_details.rb:25, 29, 116-123`). Readers should know the outcome graphs use the afnamedatum, so a paper form entered late still lands on the right date.

### F3. Personalisations and prefill
Type: gap
Above "Opties" the form can show per-questionnaire "Personalisaties" (`CreateDirect/index.tsx:100`, `ActionScreen/QuestionnaireCustomization`). Mention it and link to the relevant feature page if one covers flags.

### F4. After finishing
Type: gap
The session opens in your browser and returns to the overview when done (`fill_out_session_create_direct.rb:33`, `return_url: ...timeline`). Not stated.

### F5. Not available for Medewerker lists
Type: gap
"Direct invullen" only appears for non-professional respondents; professional lists use "Invullen…" (`ChooseQuestionnairesNew/Controls/index.tsx:64-76`). One sentence avoids confusion.

### F6. Language
Type: language
Mixes "u" ("waarin u de gewenste situatie kunt kiezen") with "je" in the list. Title "Direct Invullen" vs UI "Direct invullen" (`locales/nl/FillOutWizard.json:5`). Text names "de patiënt" while the UI inserts the respondent type ("samen met de {{respondentLabel}}", `FillOutWizard.json:94`). "Klik op 'Invullen'" is correct.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/epd/measure-direct-invullen.png` | "Direct invullen van vragenlijsten" with Interview / Overnemen van papier and "Invullen" | ok: matches `CreateDirect/index.tsx` and `FillOutWizard.json:89-99`; a second shot with "Overnemen van papier" selected would show the date field | none |
