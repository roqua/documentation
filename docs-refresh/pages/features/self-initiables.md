# Vragenlijsten op eigen initiatief

Page: `src/content/docs/docs/features/self-initiables.mdx`
Status: update
Reader: A beheerder deciding whether to enable this for a meting, a behandelaar granting it to a client, and an analyst who finds extra invullingen in the data.

## Purpose
The page should explain when to let a respondent start lists themselves (e.g. after an episode), what the respondent then sees, how to stop it, and how these invullingen look in the data. The structure is right. Most of the "Nog uit te zoeken" questions can now be answered from code. One data claim is wrong.

## Findings

### F1. Where it is switched on (open question 1)
Type: outdated
It is switched on per meting, not per questionnaire, with the checkbox "Eigen initiatief knop" on the admin edit form of a meting (`roqua/app/views/admin/organizations/measurements/_form.html.haml:13`, `roqua/config/locales/models/measurement.nl.yml:21`). The setting defaults to off (`db/schema.rb:952`). The meting page then shows a badge (`measurements/show.html.haml:9-10`). The medewerker picks which questionnaires of that meting to allow. Beheerders can do this themselves, so replace the "Neem contact met ons op" note (lines 22-26) with this.

### F2. What "Aanpassen" does (open question 2)
Type: gap
"Aanpassen" opens the page "Invulbaar op eigen initiatief" (`roqua/frontend/apps/epd/src/routes/$organizationKey.$dossierId/self_initiable_measured_questionnaires.tsx`). It lists per respondent the columns "Vragenlijst" and "Aangemaakt", with a remove button per row. Removing deletes the right (`roqua/app/graphql/mutations/self_initiable_measured_questionnaire_delete.rb:12-13`); earlier invullingen stay. Nothing else can be edited there. The confirmation text speaks of "de klaargezette {{questionnaireName}}" (`locales/nl/Timeline.json` `selfInitiable.removeConfirm`), which is misleading; note it here, or fix it in the app.

### F3. No invitation is sent (open question 3)
Type: why
Granting only stores records; nothing is sent (`roqua/app/graphql/mutations/self_initiable_measured_questionnaires_create.rb:20-38`). The behandelaar has to tell the respondent. The model does support an end date (`stop_at`) and reminders (`reminder_after_days` plus a notification template, sent by `app/cron_jobs/notify_self_initiables_in_need_of_reminder.rb`). The EPD screen cannot set these; only API callers and modules can. So "verloopt niet vanzelf" is true for rights granted in the EPD. Say that, and mention that research modules can set an end date and reminders.

### F4. Data claim is wrong (open question 4)
Type: outdated
Lines 66-69 say these invullingen do not belong to a meting, so protocol and meting look different. In fact the response is created with the measured questionnaire of the right, and so gets that meting and its protocol (`roqua/app/use_cases/responses/prepare_from_self_initiable.rb:16-25`, `responses/create.rb:41-44`). A fill-out request is created without a protocol subscription unless a measurement sequence is attached. I found no CSV export column that marks an invulling as self-initiated (`roqua/app/models/data_export/response_details.rb:5-30`). In the export they look like any invulling of that meting. The REST API is unverified.

### F5. What the respondent sees
Type: gap
After logging in with their code, a respondent with such rights first gets a choice screen:
- a heading such as "Er staat nog één vragenlijst klaar om in te vullen";
- the button "De klaargezette lijsten invullen";
- the section "Op eigen initiatief in te vullen" with "Vul nu in" per list.

(`roqua/app/controllers/fill_out/sessions_controller.rb:23-24`, `app/views/fill_out/self_initiables/index.html.haml`, `config/locales/fill_out_area/sessions.nl.yml:26-38`.)

Clients with a password account also see these lists in the cliëntportaal under "Vragenlijsten die je nu kunt invullen" (`frontend/apps/client/src/routes/portal/index.tsx:81-87`). An invulling is only created on "Vul nu in". An unfinished one is kept out of the respondent's queue "so the answer is ignored if they don't finish it" (`prepare_from_self_initiable.rb:13-14`).

### F6. Side effects when granting
Type: gap
- If the respondent type does not exist yet (e.g. no teacher), granting creates that respondent (`features/FillOutWizard/CreateSelfInitiableMeasuredQuestionnaires/index.tsx:51-75`). That new respondent has its own inlogcode, which you must pass on.
- The button is hidden on the medewerker tab unless the organisation treats medewerkers as a normal respondent (`ChooseQuestionnairesNew/Controls/index.tsx:38-46`).
- The button needs at least one list selected.

### F7. Pitfall for beheerders and the leftover section
Type: why
The right points to the questionnaire within the meting, with a database restriction on delete (`db/schema.rb:2254`, `on_delete: :restrict`). Removing that questionnaire from the meting in admin may fail or be blocked while rights exist; verify. After F1-F4 the section "Nog uit te zoeken" can go. Fold its answers into the body.

### F8. Language
Type: language
- Line 66 uses "Responses"; say "invullingen" (`roqua/CONTEXT.md` Response).
- The frontmatter has no `sidebar.order`, unlike the sibling pages.
- The screenshot note on lines 97-99 belongs in an issue, not on the page.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/epd/selfinit_enable.png` | Old-style button row: "Eigen initiatief toestaan", "Non-Respons", "Direct invullen", "Klaarzetten…"; "NOOIT INGEVULD" column | outdated: labels still match (`FillOutWizard.json`), but the styling is the old Bootstrap look and "never" is now shown as "-" (`recentAnswer.neverFilledOut`) | none |
| `/screenshots/epd/overview_selfinit_section.png` | Overview block "Invulbaar op eigen initiatief" with "Aanpassen" and a questionnaire badge | ok: matches `features/Timeline/SelfInitiableMeasuredQuestionnaires.tsx` | none |
| `/screenshots/client_selfinit_fill_out.png` | Respondent choice screen with "De klaargezette lijsten invullen" and "Vul nu in" | ok on labels (`fill_out_area/sessions.nl.yml:26-38`); unclear whether the styling still matches | none |
