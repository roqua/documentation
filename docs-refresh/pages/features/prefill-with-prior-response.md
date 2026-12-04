# Antwoorden uit een vorige invulling van dezelfde vragenlijst overnemen

Page: `src/content/docs/docs/features/prefill-with-prior-response.mdx`
Status: rewrite
Reader: A beheerder who wants medewerkers to start a repeated medewerkerlijst from last time's answers, and a medewerker who wonders where a pre-filled value came from.

## Purpose
The page should explain:
- that some questions in a medewerkerlijst start with the answer from the last invulling;
- where that value comes from;
- that it is only a starting value;
- when nothing gets filled.

It is a stub: "Dit stuk handleiding moet nog geschreven worden."

## Findings

### F1. Stub
Type: structure
The page has no content. The setup screen is already described in `admin/rom_config/prefillers/index.mdx`. The feature page should link there, not repeat it.

### F2. What the page should say, from the code
Type: why
- **Wat het doet:** when a medewerker fills in a medewerkerlijst, chosen questions start with the answer from the most recent earlier invulling of the same questionnaire in this dossier.
- **Instellen:** a beheerder opens a questionnaire within a meting, then "Voorinvullers", type "vorige invulling". Fields: "In te vullen veld", "Over te nemen vanuit", and "Hoe lang geleden" (seconds, or ISO 8601). One voorinvuller per question (`roqua/app/models/response_prefill_strategies/prefill_with_prior_response.rb:8-18`, admin docs).
- **Wat de medewerker ziet:** only in the "Invullen…" flow on the medewerker tab (`frontend/apps/epd/src/features/FillOutWizard/ChooseQuestionnairesNew/Controls/index.tsx:99-114`, `CreateFillOutSession/index.tsx`). A section "Vooraf invullen" lists "Vraag", "Waarde of foutmelding" and "Datum waardebepaling", or "Geen waarde bekend" (`locales/nl/FillOutWizard.json:109-118`, `ActionScreen/QuestionnaireCustomization/ResponsePrefillers/index.tsx`). It is not used for Klaarzetten or for Direct invullen of a client's list.
- **Wat de respondent merkt:** nothing; this is for medewerkers only.
- **Data:** the value is a starting answer, and what the medewerker submits is stored. I found no marker that an answer was pre-filled (`CreateFillOutSession/index.tsx:84-99`).

### F3. Pitfalls
Type: why
- The source is the most recent completed invulling of the same questionnaire in the dossier, by any respondent, not just medewerkers (`roqua/app/graphql/types/response_prefillers/prior_response_type.rb:4-6`). Only the exact same questionnaire counts, not a variant.
- Invullingen whose values are hidden from medewerkers are skipped (`prefill_with_prior_response.rb:44-47`).
- Nothing is filled if the last invulling is older than the set period, or if the source question was left empty (`prefill_with_prior_response.rb:20-29`).
- A lab value chosen for the same question wins over this value (`CreateFillOutSession/index.tsx:153-155`).

## Screenshots

None
