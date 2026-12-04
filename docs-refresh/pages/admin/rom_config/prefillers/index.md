# Voorinvullers

Page: `src/content/docs/docs/admin/rom_config/prefillers/index.mdx`
Status: update
Reader: A ROM coordinator or functional admin who wants staff to fill out a questionnaire faster by prefilling answers from an earlier response or from lab results.

## Purpose
The page should explain what prefilling does for the person filling out, where it is configured, what each field means, and when a value is not prefilled (too old, wrong unit, hidden answers). The field explanations are useful, but the navigation, labels and the unit rule are outdated, and the "why" belongs on the two feature pages, which are still empty.

## Findings

### F1. Navigation: no wrench, name link instead
Type: outdated
"klik je bij de vragenlijst ... op de steeksleutel". In a measurement the questionnaire name is a link to its edit page; there is no wrench (`app/views/admin/organizations/measurements/show.html.haml:48`). The prefillers are a section "Voorinvullers" below the form on that page, with buttons "Voorinvullen uit eerder ingevulde lijst" and "Voorinvullen uit labwaarden-koppeling" (`measured_questionnaires/edit.html.haml:28-33`, `config/locales/admin_area/response_prefillers.nl.yml`). Table columns: ID, "Soort invuller", "In te vullen veld", "Invullen met", Acties (pencil and trash).

### F2. Unit matching rule is wrong
Type: outdated
Page: "hoofdlettergevoelig, en liters komen meestal terug als `L`". The code treats `L` and `l` as equal and otherwise compares exactly; a lab value with a different unit is skipped (`app/models/response_prefill_strategies/prefill_with_fhir_observation.rb:46-48, 83-85`). The form hint says something else again: "Wij controleren niet of deze eenheid overeenkomt met de eenheid die het formulier verwacht, en we doen geen conversies." (`config/locales/models/response_prefiller.nl.yml:37`). Correct meaning: RoQua checks the lab's unit against this field, not against the questionnaire. Document that and flag the confusing hint to devs.

### F3. Field labels changed
Type: outdated
- "Fhir endpoint" is "FHIR-server", and it is a select of servers RoQua configured (`response_prefiller.nl.yml:21`).
- "Code" is "Code voor de labwaarde binnen dit coderingssysteem"; "Eenheid" is "Eenheid van opgevraagde labwaarde"; the age fields are "Hoe lang geleden mag de vorige invulling hoogstens zijn" / "Hoe oud mag de labbepaling hoogstens zijn".
- "In te vullen veld" cannot be changed after creation (`response_prefillers/_form.html.haml:12`, `doc/release_notes/2026-08-12-beheerformulieren-slaan-alle-velden-op.md`). Say "delete and recreate".

### F4. Age limit behaviour
Type: why
For lab values the age limit is rounded to whole days (query uses `date=gt<YYYY-MM-DD>`, `prefill_with_fhir_observation.rb:73-79`), and the newest matching value is used. For prior responses, only responses whose values are visible to professionals count, newest first (`prefill_with_prior_response.rb:42-47`). So a questionnaire with "Antwoorden verbergen in interface" never prefills from earlier responses. Worth a line. Suggest giving examples in ISO8601 (`P90D`) rather than seconds.

### F5. Lab results are being reworked
Type: structure
`docs/features/lab-results.mdx` says the feature is being changed. The app has a new "Actieve laboratoria" setting and lab models (`config/locales/admin_area/settings.nl.yml` `active_labs`, `app/controllers/admin/lab_observables_controller.rb`). The FHIR part of this page may soon be obsolete. Check with the team before investing in it.

### F6. "Why" belongs on the feature pages
Type: structure
`docs/features/prefill-with-prior-response.mdx` and `docs/features/lab-results.mdx` exist but are placeholders. This page has the setup details; the feature pages should carry purpose, staff/respondent experience and pitfalls, and this page should link to them. Also consider moving this page under Protocollen, since it is a section of the measured-questionnaire page, not a separate menu item.

### F7. Who sees prefilled values
Type: gap
The page says prefilling happens when a "medewerker" fills out. I could not confirm in the Rails code whether prefilling also applies to respondent fill-outs (the strategies are exposed via GraphQL, `app/graphql/types/measured_questionnaire_type.rb:28`). Verify before writing; it matters for patients.

### F8. Language
Type: language
"Een labwaardenserver verschillende soorten data teruggeven" misses "kan". "zgh" should be "zogeheten". "an sich" is fine but informal. Prior-response age field text says "aantal seconden dat een labwaarde oud mag zijn" (copy-paste from the lab section). Screenshot headings say "Prefillers" in English.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/prefillers/edit_measured_questionnaire_button.png` | Old measurement page with wrench and trash buttons, arrow annotation | outdated: questionnaire name is the link; no wrench | none |
| `/screenshots/prefillers/prefillers_list.png` | "Prefillers" section with two add buttons, Bewerk/trash | outdated: heading now "Voorinvullers", extra "Invullen met" column, icon buttons | none |
| `/screenshots/prefillers/prior_response_form.png` | Old breadcrumb (ROM-config / Protocollen / ...), prior-response form | outdated: layout/breadcrumb; fields still match (`_form.html.haml:18-19`) | none |
| `/screenshots/prefillers/fhir_prefiller_form.png` | Old FHIR form with "Fhir endpoint" | outdated: label now "FHIR-server", layout changed | none |
