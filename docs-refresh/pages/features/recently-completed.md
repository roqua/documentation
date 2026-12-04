# Recent ingevulde vragenlijsten

Page: `src/content/docs/docs/features/recently-completed.mdx`
Status: rewrite
Reader: A medewerker who sees "Recentelijk" while choosing questionnaires and wonders whether to offer the list again. Also a beheerder setting a "Tijdspanne".

## Purpose
The page should explain what "recent" means, where the period is set, what changes in the selection screen, and that it is only advice. It is one paragraph, describes a screen element that no longer exists, and does not follow the feature-page structure.

## Findings

### F1. The "recent ingevulde lijsten" group is gone
Type: outdated
The page says recent lists appear "onderaan in een groepje". The new wizard does not use that group: the `listOfRecentlyCompletedQuestionnaires` strings are unused. The "Laatst ingevuld" column now shows one of (`roqua/frontend/apps/epd/src/features/FillOutWizard/ChooseQuestionnairesNew/QuestionnaireTable/RecentResponseColumn.tsx:26-50`, `locales/nl/FillOutWizard.json:11,29-33`):
- "Recentelijk", for a list filled in within the period;
- the date, otherwise;
- "-", when never filled in;
- "Niet beschikbaar", when the list is for another respondent type.

### F2. Effect: no pre-tick, only advice
Type: why
A list set to "Standaard aangevinkt" is not pre-ticked when it is recent (`ChooseQuestionnairesNew/helpers.tsx:191-199`). Nothing is blocked: the medewerker can still tick the list and klaarzetten it. Nothing ends up in the data. Say both.

### F3. Where and by whom the period is set
Type: outdated
The "Tijdspanne" is set per questionnaire within a meting, on the measured questionnaire's edit screen (`roqua/spec/features/screenshots/admin_recently_answered_questionnaires_spec.rb:27-29`). So it differs per meting, and through that per protocol, not "per vragenlijst". Beheerders set it (an Account in `roqua/CONTEXT.md`), not "medewerkers met toegang tot de admin-interface".

### F4. Matching is per respondent type
Type: why
Recency is checked per respondent type: a recent invulling by the parent does not mark the list as recent on the client's tab (`helpers.tsx:175-188`). Matching is on the questionnaire only, so an invulling from another meting or protocol does count. Both are pitfalls worth a line.

### F5. Structure
Type: structure
The page should follow the sections from `features/index.mdx`: Wat het doet, Instellen (link `admin/rom_config/protocols#tijdspanne`), Wat de medewerker ziet, Wat de respondent merkt (nothing), Data (nothing), Valkuilen (F4). A screenshot can be generated: `epd_recently_answered_questionnaires` in `spec/features/screenshots/epd_recently_answered_questionnaires_spec.rb:44`, which uses the new wizard. Both scenarios in that spec share one name. Separately, the admin page shows `epd_recently_answered_fixed_questionnaires.png` in the old wizard style.

### F6. Language
Type: language
"Als dit van een vragenlijst is ingesteld" is awkward. Otherwise the language is fine.

## Screenshots

None
