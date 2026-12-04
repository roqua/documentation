# Labbepalingen automatisch invullen

Page: `src/content/docs/docs/features/lab-results.mdx`
Status: rewrite
Reader: A medewerker filling in a somatic-screening medewerkerlijst who wants lab values from the lab system instead of retyping them. Also a beheerder asking what needs to be set up.

## Purpose
The page should explain:
- that lab results are fetched from the organisation's lab system and offered per question;
- that the medewerker chooses which result to use;
- how old results may be;
- what is stored.

It says the change is still in progress. It has landed.

## Findings

### F1. The change has landed
Type: outdated
Commits "Lab values in db as models (#481)" (2025-10-30), "LabObservables in sorted and in groups (#530)" (2025-12-09) and "Add FillOutWizard support for LabFields and LabTestResults (#577)" (2026-01-21). Release note `roqua/doc/release_notes/2026-01-21-vergrendelen-antwoorden-labwaarden-import.md`: "Betere interface om labwaarden te kiezen om te importeren in lijsten." The page can be written now.

### F2. What the page should say, from the code
Type: why
- **Instellen:** mostly done by RoQua.
  - Lab observables, and which question maps to which observable, are global seeds. The admin page is read-only: "Labwaarden worden beheerd via het seeds bestand" (`roqua/config/locales/admin_area/lab_observables.nl.yml`).
  - Each organisation has a lab list `active_labs`: certe, isala, treant (`roqua/app/models/lab_code.rb:2`, `organization/org_settings.rb:96-97`), plus a FHIR endpoint.
  - Per questionnaire within a meting there are `lab_fields_enabled` (default on) and `lab_max_age_in_days` (default 90) (`db/schema.rb:980-981`). I found no admin screen for these two.
- **Wat de medewerker ziet:** in the "Invullen…" flow, the section "Labbepalingen overnemen uit bronsysteem" (`locales/nl/FillOutWizard.json:18-27`, `ActionScreen/QuestionnaireCustomization/LabObservables/index.tsx`):
  - a table of questions against dates, with the latest result per question already selected (`LabObservables/utils.ts:36-55`);
  - "Blanco" and "Wis alle selecties";
  - a column header click that takes all results from that date;
  - "Haal nieuwere labresultaten op";
  - "Toon ook N velden zonder bekende labresultaten".
- **Respondent:** nothing; medewerker lists only.
- **Data:** fetched results are stored in RoQua per dossier (`roqua/app/models/lab_test_result.rb`). The fetch sends the medewerker's EPD id in a JWT to the lab server (`roqua/app/graphql/mutations/lab_test_results_fetch_all.rb:37-38`). The chosen value becomes the answer.
- **Valkuilen:**
  - only for lists filled in through "Invullen…";
  - results older than the maximum age are hidden;
  - a chosen lab value overrides an old-style voorinvuller for the same question (`CreateFillOutSession/index.tsx:153-155`).

### F3. Two mechanisms side by side
Type: structure
The old per-question FHIR voorinvuller (`ResponsePrefillStrategies::PrefillWithFhirObservation`, described in `admin/rom_config/prefillers/index.mdx` with units and LOINC codes) still exists next to the new one. The owner should decide which one the docs present as current, and update the admin page to match. The title promises "automatisch invullen", but the medewerker now confirms a pre-selected value. A dossier route `/lab_test_results` exists but is not in the menu.

## Screenshots

None
