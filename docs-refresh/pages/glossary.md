# Glossary

Page: `src/content/docs/docs/glossary.mdx`
Status: rewrite
Reader: A medewerker or beheerder who meets a RoQua word (dossier, respondent, meting, invulling, non-respons) and wants to know what RoQua means by it, in the words their organisation uses.

## Purpose
The page should pin down the words the rest of the manual relies on, so readers can map them to their own work. It should follow the domain language in `roqua/CONTEXT.md`. It is written as a developer's model tour ("Het centrale model in onze applicatie"), covers five terms, and uses some terms CONTEXT.md says to avoid. Several terms that the manual uses all the time are not defined at all.

## Findings

### F1. English title
Type: language
The title is "Glossary" (line 2), while the page is Dutch and `index.mdx:32` links to it as "begrippenlijst". Rename the page to "Begrippenlijst".

### F2. Dossier definition is EPD-only and developer speak
Type: outdated
Line 11 says access always runs through the EPD module, started from the EPD, which supplies "een nummer". In CONTEXT.md, a dossier belongs to a Dossier Source. That source can be an EPD, but also an import or nothing (`roqua/CONTEXT.md`, "Dossier Source", "epd_id"). Whether client details can be edited in RoQua depends on that source (see `epd/client-data.mdx`). Rewrite the section from the reader's side: one organisation's file on one client, where it comes from, and what is linked to it.

### F3. Respondent definition contradicts CONTEXT.md
Type: outdated
Line 15 says "Respondenten gaan over mensen, en dit is waar we hun naam en contactgegevens opslaan". It also calls the client the "patient-respondent". CONTEXT.md says a respondent is one answering role on one dossier, and the same person is a separate respondent for each dossier and role. It also says to say "cliënt", not "patient". Facts the page should add:
- There is at most one respondent per type per dossier (`roqua/frontend/apps/epd/src/components/CreateRespondentsButton.tsx:24-27`).
- Only the client respondent has a name. The other types get a non-identifying "Label" (`roqua/frontend/apps/epd/src/components/RespondentForm/index.tsx:114-160`).
- The "profess" type stands for the lists that medewerkers fill in (CONTEXT.md "Respondent type").

### F4. "Responses" and "Respons"
Type: language
The heading "Responses" (line 21) is English. CONTEXT.md marks "respons" as internal, and says to use "ingevulde vragenlijst" or "invulling" with external parties. The rest of the manual already says "invulling". Rename the heading, use one term, and add "Antwoord" for a single question (CONTEXT.md "Answer").

### F5. Missing terms
Type: gap
The manual uses these terms without ever defining them: protocol; meting, both as a plan step and as a "klaargezette meting" (CONTEXT.md "Measurement"); automatisch protocol; uitnodiging (CONTEXT.md says to avoid "brief"); rapporttemplate and rapport; medewerker vs beheerder (CONTEXT.md "Professional" and "Account"); afdeling/team (a filter, not ownership); inlogcode; eigen initiatief; tijdspanne. Add them, using CONTEXT.md as the source.

### F6. Non-respons: automatic case is vague
Type: why
Line 29 says RoQua records a non-respons "wanneer een of meerdere vragenlijsten niet beantwoord worden". What actually happens is narrower. When a klaargezette vragenlijst passes its einddatum, a cron job creates a non-respons with reason code 04 "Patiënt retourneert meetinstrument niet" (`roqua/app/cron_jobs/cleanup_expired_responses.rb`, `roqua/app/use_cases/responses/expire.rb:29-35`). Since November 2026 every list has an einddatum (`roqua/doc/release_notes/2026-11-24-vragenlijsten-altijd-einddatum.md`). The reason codes follow the SBG MDS list (`roqua/app/models/non_response.rb:1-30`). Readers who find code 04 in their data need to know it can be automatic.

### F7. Language
Type: language
- Typos: "genoemd word" (line 7) should be "wordt", and "beantwoord" (line 23) should be "beantwoordt".
- Line 27 has a double space after "##".
- "patient" (line 15) is missing the trema.
- Developer phrasing: "Bovenstaande modellen", "het belangrijkste model van onze applicatie".
- Line 7 says "jullie" while the rest of the manual says "je".

## Screenshots

None
