# Vragenlijsten afnemen

Page: `src/content/docs/docs/epd/measure/index.mdx`
Status: update
Reader: A clinician who wants to start a measurement for this client and needs to find the right protocol quickly.

## Purpose
The entry page for "Nieuwe meting". It should explain the three things you can start (a manual measurement, an automatic protocol, an expert module), when to choose which, and how to find the right one with filters, search, favourites and sorting. Filters are described well; the choice between manual and automatic is left as a TODO.

## Findings

### F1. TODO left in: automatic protocols not explained
Type: structure
Line 16 reads "Automatische protocollen: TODO". This is exactly the "which do I pick" decision. Suggested content: a manual measurement prepares lists once, now or at a set moment; an automatic protocol keeps preparing lists on a schedule until its end date or until stopped, and sends invitations and reminders itself. Link to `automatic_protocols`.

### F2. Button label and location
Type: outdated
The button is "Nieuwe meting" (lower case m) in the top-right header, next to "Menu" (`frontend/apps/epd/src/locales/nl/PageHeader.json:8`, `components/PageHeader/index.tsx:61-70`). Shortcut `Ctrl/Cmd+M` opens it (`PageHeader/index.tsx:22-28`). "Menu" → "Vragenlijsten" opens the same page pre-filtered on "Handmatige metingen" (`app/models/organization_navbar.rb:41-47`). The page title is "Start nieuwe meting" (`locales/nl/Measure.json:17`).

### F3. Favourites only go to the top with the default sort
Type: outdated
Starred protocols move to the top only when "Sorteer op" is "Favorieten eerst", the default (`hooks/useSortState.ts:6`, `features/Measure/Choose/functions.ts:applySorting`). Other options: "Standaard", "Alfabetisch A-Z", "Alfabetisch Z-A" (`Measure.json:35-40`). The sort is not remembered between visits. Starred protocols open by default (`ProtocolCard.tsx:31`). Expert modules can be starred too (`ResearchProjectCard`). The "Sorteer op" control is not mentioned at all.

### F4. Filter labels differ from the UI
Type: outdated
- "Type meting" options are "Alle soorten", "Auto-protocollen", "Handmatige metingen", "Expertmodules" (`Measure.json:23-30`), not "Alle" / "Autoprotocollen".
- "Toon afdeling" with default "Toon alle", or "Kies een afdeling" when required (`Measure.json:18-22`). When the organization requires a department, no protocols are shown until one is picked ("Kies eerst een afdeling", `features/Measure/Choose/index.tsx:93-99`). The filter is hidden when the organization has no departments (`Filters.tsx:29-32`).
- Respondent types are "Patiënt", "1e Ouder", "2e Ouder", "Leraar", "Mantelzorger", "Medewerker" (`locales/nl/common.json` respondent.type). There is no "partner".

### F5. Search also matches automatic protocols and modules
Type: outdated
Search matches protocol name, measurement name, questionnaire name, automatic-protocol name and expert-module name (`functions.ts:showProtocol`, `showMeasurement`, `showAutoProtocol`, `showResearchProject`). The placeholder says so: "Zoek een protocol, autoprotocol, vragenlijst of module". Matching questionnaires are listed as "Bevat:" with up to nine badges, then "en meer..." (`MeasurementLink.tsx:44-55`).

### F6. Why: what the department filter changes beyond this page
Type: why
"Deze instelling ... wordt ook op andere pagina's gebruikt" is vague. Concretely: it is saved on your profile, pre-filters invitation templates, and is stored on the lists you prepare and exported as `<quest>_location` (`app/graphql/mutations/fill_out_request_create.rb:58`, `app/models/data_export/response_details.rb:20`). Link to first_use (or wherever that explanation lands) instead of repeating it.

### F7. Measurements without respondent types are hidden
Type: why
A measurement whose questionnaires have no respondent type never shows (`functions.ts:showMeasurement`, `hasRespondentTypes`). Protocols limited to other departments are hidden when a department is chosen. Readers who "can't find" a protocol should be told to check the department filter first and otherwise ask their ROM-coördinator.

### F8. What is in the list
Type: gap
Each protocol card shows "X auto-protocollen en Y handmatige metingen"; each measurement row shows the number of questionnaires and the respondent type (or "N types respondenten") (`ProtocolCard.tsx:72-82`, `MeasurementLink.tsx:33-41`). Help the reader read this, so they can tell before clicking whether a measurement is for the client or for themselves.

### F9. Language
Type: language
"Nieuwe Meting" should be "Nieuwe meting". "slaat op naar je gebruikersprofiel" should be "wordt opgeslagen in je profiel". "Ster-knopje" → "ster". A `##` heading inside a `:::tip` block breaks the outline. The tip uses a raw `<img>` of `/icons/star-icon.png` with inline styles.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/epd/measure-page.png` | "Start nieuwe meting" with filters, search, "Alle protocollen", "Sorteer op: Standaard", three protocol cards | ok: matches `routes/.../measure.tsx` and `Measure.json`; shows non-default sort "Standaard", retake with "Favorieten eerst" and one starred protocol | none |
| `/screenshots/epd/measure-filters.png` | Header with three filters and search | ok: labels match `Measure.json` | none |
| `/icons/star-icon.png` | Empty star at the left of a card | ok: matches `FavoriteButton` star | none |
