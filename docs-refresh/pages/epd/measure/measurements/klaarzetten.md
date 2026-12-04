# Klaarzetten

Page: `src/content/docs/docs/epd/measure/measurements/klaarzetten.mdx`
Status: rewrite
Reader: A clinician who selected questionnaires for a client (or parent, teacher) and wants them filled out at home, with or without an invitation and reminder.

## Purpose
The most used action in the module. The page should walk through the "Klaarzetten en uitnodigen" form section by section and explain the consequences: when the lists become fillable, when they expire, what the respondent receives and when, what happens with a letter, and what to do when there is no e-mail address. The current page is one screenshot, one sentence ("Op het tweede scherm...") and four tips, one of them wrong.

## Findings

### F1. Wrong claim about missing e-mail
Type: outdated
The tip says the invitation option is hidden when no e-mail is known. The option "Via email versturen zodra invulbaar" is shown but disabled, with the warning "Via e-mail versturen is niet mogelijk omdat er een e-mailadres mist voor deze respondent. U kunt de respondent hierboven aanpassen om dit toe te voegen." The letter option stays available (`frontend/apps/epd/src/features/FillOutWizard/CreateFillOutRequest/InviteOptions.tsx:28-47`, `InviteSection.tsx:38-42`, `locales/nl/FillOutWizard.json:82`). The respondent row shows "Geen e-mailadres bekend." and has a "Bewerken" button to add one (`RespondentSection.tsx:96-127`).

### F2. Default invitation choice is not only a protocol setting
Type: outdated
The default is "Via email versturen zodra invulbaar" only when the protocol has its own template and the respondent has an e-mail; otherwise "Niet uitnodigen" (`CreateFillOutRequest/index.tsx:73-76`). The preselected template is the protocol's first template, else the first general one (`index.tsx:78-79`). Templates are grouped "Van dit protocol" and "Algemene uitnodigingen" under "Selecteer een uitnodiging:" (`TemplateSelector.tsx`, `FillOutWizard.json:77-79`). If no template exists, both invite options are disabled with "Uitnodigen is niet mogelijk, omdat er geen template beschikbaar is voor dit protocol." (`FillOutWizard.json:81`).

### F3. No walk-through of the form
Type: gap
Sections, top to bottom (`CreateFillOutRequest/Main.tsx:40-55`):
- "Vragenlijsten", with optional "Personalisaties", lab and prefill blocks per questionnaire (`ActionScreen/QuestionnaireCustomization`). Link to `docs/features/lab-results` and `docs/features/prefill-with-prior-response`.
- "Respondent": "Kies voor wie deze lijsten moeten worden klaargezet", with "Bewerken", or "Respondent aanmaken" when the dossier has no respondent of this type yet (`RespondentSection.tsx:22-90`).
- "Moment": "Invulbaar vanaf" (date and time; earliest yesterday, latest one year ahead, `MomentSection.tsx:33-40`) and, if the organization sets it, "Klaargezette lijsten verlopen na" (`MomentSection.tsx:19`, `Expires.tsx`).
- "Uitnodigen": "Niet uitnodigen", "Via email versturen zodra invulbaar", "Via brief uitnodigen (volgende scherm geeft optie tot printen)"; with e-mail, "Stuur reminder na: N dagen (laat leeg om geen reminder te sturen)", max about 3 months (`Reminder.tsx:9-33`); a "Preview" of the invitation.
- The submit button changes: "Klaarzetten", "Klaarzetten en uitnodiging inplannen", "Klaarzetten en brief aanmaken" (`CreateFillOutRequest/helpers.ts:9-18`).

### F4. Why: what happens after you click
Type: why
- Lists appear under "Aankomende vragenlijsten" on the overview right away, as "Vanaf <datum> invulbaar" if the start is later (`app/use_cases/fill_out_requests/create.rb:24-31`).
- E-mail: the invitation is scheduled for the "Invulbaar vanaf" moment, not sent at click time; you return to the overview (`fill_out_requests/create.rb:58-64`, `CreateFillOutRequest/index.tsx:127-131`).
- Letter: an invitation is created at once and you land on its page to print, download PDF/Word, or still e-mail it (`app/graphql/mutations/fill_out_request_create.rb:72-77`, `index.tsx:122-126`). Link to the notifications page.
- The invitation and reminder are skipped when all lists of this request are already completed or expired, and when the client is registered as deceased (`app/jobs/fill_out_request_callback_job.rb:13, 53-58`). The tip "herinnering alleen als de lijst nog niet is ingevuld" is right in spirit; say "zolang er nog iets openstaat".
- Expiry: lists expire after the organization's setting, or one year by default (`app/use_cases/responses/create.rb:23`, release note `2026-11-24-vragenlijsten-altijd-einddatum.md`). After that the respondent can no longer fill them out.
- A toast "De volgende lijsten zijn dubbel klaargezet: ..." warns when a list was already pending (`FillOutWizard.json:61`, `index.tsx:114-120`).
- If you ticked "Ontvang een e-mail wanneer een vragenlijst die ik heb klaargezet wordt ingevuld" in your preferences, you get a mail when this request is finished (`fill_out_request_callback_job.rb:96-101`).

### F5. Structure: content is all in a tip, page starts mid-flow
Type: structure
"Op het tweede scherm" assumes the reader came from the measurements page. Open with one sentence on when you get here, then the sections, then a "Goed om te weten" list. Move the four hints out of the `:::tip` raw `<ul class="hints hints-sidebar">`.

### F6. Language
Type: language
"roquacoordinator" should be "ROM-coördinator" (the term the UI uses, `config/locales/epd_area/protocol_subscriptions.nl.yml:38`). "email" vs "e-mail". "uitnodiging/herinnering" slash; the UI says "reminder" in the field label but "herinnering" elsewhere; pick one in prose and quote the label verbatim.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/epd/measure-klaarzetten.png` | "Klaarzetten en uitnodigen" with Respondent, Moment, Uitnodigen (Niet uitnodigen selected), "Klaarzetten" | ok: labels match `FillOutWizard.json:55-88`; does not show template selector, reminder or expiry row, so add a second shot with e-mail selected | none |
