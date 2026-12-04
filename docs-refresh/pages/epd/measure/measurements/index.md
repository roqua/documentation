# Handmatig klaarzetten

Page: `src/content/docs/docs/epd/measure/measurements/index.mdx`
Status: update
Reader: A clinician who opened a measurement and must pick which questionnaires to use and which of the four actions fits the situation.

## Purpose
This page is the decision point of the manual flow: select lists for a respondent, then choose Klaarzetten, Direct invullen, Non-Respons or Eigen initiatief toestaan (or Invullen for professional lists). It should help the reader choose, and warn about re-sending lists that are still valid. The routing text is good; all four screenshots of the table are outdated and some labels changed.

## Findings

### F1. Table changed: one name column, "Laatst ingevuld", info button
Type: outdated
Since December 2025 the table shows name and description in one column, a "Laatst ingevuld" column and an info button that opens a side panel with licence, calculated scores and automatic actions after completion (`frontend/apps/epd/src/features/FillOutWizard/ChooseQuestionnairesNew/helpers.tsx:66-105`, `QuestionnaireTable/InfoSheet.tsx`, commit `3f9d1b768c`). The column the page calls "recent antwoord" is now "Laatst ingevuld" (`locales/nl/FillOutWizard.json:11`). Its values: a date, "Recentelijk" when inside the questionnaire's timespan, "-" when never filled out, "Niet beschikbaar" when the list is answered by another respondent type (`RecentResponseColumn.tsx:22-50`, `FillOutWizard.json:29-33`).

### F2. Link the "recent" explanation to the feature page
Type: structure
The last bullet repeats part of `docs/features/recently-completed`. Link to it and explain "Recentelijk" there. Note: that feature page describes a separate group "recent ingevulde lijsten", which the current table no longer has (the locale keys `listOfRecentlyCompletedQuestionnaires` are unused). Flag for whoever audits the feature page.

### F3. Medewerker tab: "Invullen…", and the organization exception
Type: outdated
The professional button is "Invullen…" (`ChooseQuestionnairesNew/Controls/index.tsx:92-106`). When the organization setting `treat_professional_as_regular_respondent` is on, professional lists also get "Non-Respons" and "Klaarzetten…" (not "Direct invullen") (`Controls/index.tsx:39-40, 64-76`, `app/models/organization/org_settings.rb:80`). The page says professionals only ever get "Invullen".

### F4. Professional "Invullen" page has more than a date
Type: gap
Besides "Afnamedatum:" the page may show "Personalisaties", "Labbepalingen overnemen uit bronsysteem" and "Vooraf invullen" blocks per questionnaire (`features/FillOutWizard/CreateFillOutSession/index.tsx:120-140`, `ActionScreen/QuestionnaireCustomization`). Link to `docs/features/lab-results` and `docs/features/prefill-with-prior-response`. Also say what the date does: it becomes the response's observation date, exported as `<quest>_date` (`app/models/data_export/response_details.rb:29`), which is why entering an old date matters for graphs.

### F5. Why: choosing between the four actions
Type: why
The routing text describes each button but not the trade-offs. Suggested comparison: Klaarzetten = respondent fills out on their own device, with code/invitation, list can expire; Direct invullen = you enter answers now, no code, interview or from paper, date can be in the past; Non-Respons = you record why no measurement happens (counts for ROM reporting, see non-respons page); Eigen initiatief toestaan = no measurement now, a standing right. Also: buttons stay disabled until at least one list is selected (`Controls/index.tsx:41`).

### F6. Tabs and preselection
Type: gap
One tab per respondent type, in the order Medewerker, Patiënt, 1e Ouder, 2e Ouder, Leraar, Mantelzorger (`ChooseQuestionnairesNew/RespondentTabs/index.tsx:63-70`). There is a search box, a counter "N vragenlijsten gekozen", and paging per 100 rows (`QuestionnaireTable/index.tsx:33-52`, `helpers.tsx:142`). Preselection rule in the page is correct: preselected by the admin unless filled out within the timespan (`helpers.tsx:191-199`).

### F7. Title vs sidebar label
Type: structure
Title "Handmatig klaarzetten", sidebar label "Handmatige metingen". The page covers more than klaarzetten. Use "Handmatige metingen" for both.

### F8. Language
Type: language
"medewerkerlijsten direct in beantwoord en ingevuld" is garbled. "de meest gebruikelijke route dat je de vragenlijsten klaar voor afname" is missing a verb ("klaarzet"). "en vragenlijsten zijn voor de mantelzorger" has a stray "zijn". "Tenslotte" should be "Ten slotte". "Direct Invullen" and "Non-respons" in text vs "Direct invullen" and "Non-Respons" in the UI (`FillOutWizard.json:4-5`). "recent antwoord" lower-case quoted label.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/epd/measure-measurement.png` | Measurement page with tabs, search, Naam/Omschrijving/licence ($) icon/clipboard icon/"Recent antwoord" columns, "NOOIT INGEVULD" | outdated: separate description, licence and callbacks columns removed; header now "Laatst ingevuld", never-filled shows "-" (`helpers.tsx`, `FillOutWizard.json:11,31`) | none |
| `/screenshots/epd/measure-professional-controls.png` | One selected row with licence ($) icon and "NOOIT INGEVULD", "Invullen..." button | outdated: row layout as above; button bar still matches | none |
| `/screenshots/epd/measure-professional.png` | "Invullen" page with Afnamedatum | ok: matches `CreateFillOutSession` and `FillOutWizard.json:49-54` | none |
| `/screenshots/epd/measure-respondent-controls.png` | Rows with icon column and "NOOIT INGEVULD", buttons Non-Respons / Direct invullen / Klaarzetten... | outdated: row layout as above; buttons still match `Controls/index.tsx` | none |
