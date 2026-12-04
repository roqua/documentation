# Cliëntgegevens

Page: `src/content/docs/docs/epd/client-data.mdx`
Status: update
Reader: A medewerker who needs to correct a client's birth date or gender for scoring, add a parent or teacher as respondent, or fix an e-mail address.

## Purpose
The page should explain:
- why RoQua keeps its own demographics next to the EPD's;
- what changing them does to scores (new invullingen only);
- what a respondent is and why there is one per type;
- what a label is and why it must not contain a name.

The base is sound and the warning about labels is correct. The add-respondent steps are outdated, and the most important consequence of editing demographics is missing.

## Findings

### F1. Adding a respondent works differently
Type: outdated
Lines 23-25 describe "Toevoegen..." followed by a label and e-mail form. Now:
- "Toevoegen" is a dropdown that asks "Welk soort respondent wil je toevoegen?" and lists only the types not yet present.
- Picking a type creates the respondent at once and opens its edit page (`roqua/frontend/apps/epd/src/components/CreateRespondentsButton.tsx:19-60`, `features/RespondentEditor/hooks.ts:19-35`).
- When all types exist, the button is disabled with the tooltip "Alle soorten respondenten zijn al toegevoegd."

### F2. The client's own form is not described
Type: gap
For the client respondent the form has Voornaam, Achternaam, E-mail, Telefoon and "Aanspreekvorm / voornaamwoorden" with optional single terms. Other types only get "Label" and E-mail (`components/RespondentForm/index.tsx:114-260`). Fields that come from the EPD are locked, with the notice "Sommige velden worden uit het EPD overgenomen, en zijn daarom niet in RoQua aanpasbaar." The pronouns set salutations in letters to the client (`locales/nl/RespondentEditor.json` `pronounPresetDescription`).

### F3. Effect of changing demographics
Type: why
Line 13 explains why demographics are separate, but not what a change does. The edit screen ("Demografische gegevens voor bepalen van normgroep") lets you keep the EPD value or set your own per field (`components/DemographicsForm/OverrideEpdValue.tsx`). Its own help text says changes only apply to new invullingen; earlier scores are not recalculated (`RespondentEditor.json` `demographicsForm.description`). The same text says the norm group can be adjusted per invulling "op de Overzicht-pagina". I found no such control in the code: the only related mutation is `roqua/app/graphql/mutations/demographics_update.rb`. Verify before repeating that claim. Uitkomsten shows the norm group used per invulling ("Interpretatie: geslacht … geboortejaar"); link there.

### F4. Parts of the screen not mentioned
Type: gap
The page does not mention:
- the "Extra gegevens" block, holding dossier fields a beheerder defines (`routes/$organizationKey.$dossierId/dossier/index.tsx:67-90`). It is visible in the screenshot.
- the "Beheer login" button. Link to `epd/client-portal-login`.
- the e-mail delivery status under the e-mail field, which explains why a respondent gets no mail: bounce, unsubscribe, spam complaint and so on (`RespondentEditor.json` `emailSuppressionStatus`).
- that the pencil icon in the dossier card at top left leads to this screen.

### F5. Roadmap note and respondent limits
Type: outdated
The NB on line 19 ("We werken toe naar … onbeperkt aantal respondenten") is still not true. It is one per type (`CreateRespondentsButton.tsx:24-27`); the code also says "once we support N-respondents" (`features/FillOutWizard/CreateSelfInitiableMeasuredQuestionnaires/index.tsx:55`). Drop the roadmap promise and state the limit as a fact. Also say that respondents cannot be removed: there is no delete mutation in `roqua/app/graphql/mutations/`. Since #940 the label defaults to the Dutch type name (commit bf4e608f9e).

### F6. Label warning is correct; say what the label is for
Type: why
The warning about the label is accurate. The label is exported as `respondent_label` (`roqua/app/models/data_export/response_details.rb:12,55`, `questionnaire_headers.rb:45`). The UI hint says "Een niet-identificerende beschrijving, dus geen naam." Add what the label is for: telling colleagues who this parent or teacher is, for example "moeder" or "mentor groep 7".

### F7. Structure and language
Type: language
- The menu item is "Cliëntgegevens" (`navbar.nl.yml` `navitem.dossier`) but the screen header is "Dossiergegevens" (`RespondentEditor.json` `index_header`). Mention both so readers recognise the screen.
- The page mixes "we" and "u" ("Nu krijgt u", line 25), while the rest of the manual says "je".
- "geanonimiseerd databestanden" should be "geanonimiseerde"; "los getrokken" should be "losgetrokken".
- The page has no intro sentence above the screenshot.
- Demographics and norm groups run through the EPD, scoring, Uitkomsten and the export (gender, birth_year), so they are a candidate feature page.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/epd/dossier-index.png` | Dossiergegevens with Demografische gegevens, Extra gegevens, Respondenten, "Toevoegen", "Bewerken" and "Beheer login" | ok: matches `routes/$organizationKey.$dossierId/dossier/index.tsx` and `RespondentEditor.json` | none |
