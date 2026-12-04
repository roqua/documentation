# Klaargezette vragenlijsten beheren

Page: `src/content/docs/docs/epd/overview/pending-responses.mdx`
Status: update
Reader: A clinician who prepared the wrong lists, or whose client will not fill them out, and wants to reorder or cancel them correctly.

## Purpose
The page should help the reader decide between cancelling silently and cancelling with a non-response reason, and understand what each choice leaves in the dossier and the data export. It explains the clicks well enough but labels are partly wrong and the consequence of the reason choice is only half told.

## Findings

### F1. Button and option labels are wrong
Type: outdated
The confirm button is "Ja, verwijderen", not "Ok"; the cancel button is "Annuleren" (`frontend/apps/epd/src/locales/nl/common.json:13,19`, `features/Timeline/PendingResponses/RemovalButton.tsx:155-160`). The first option is "Geen reden registreren" without a full stop (`locales/nl/Timeline.json:19`).

### F2. Explain what each choice does to the data
Type: why
Without a reason the pending responses are detached from the fill-out task and set inactive; the timeline entry is regenerated (`app/use_cases/responses/delete_all_without_authorization.rb:32-38`). With a reason, a `NonResponse` is created and linked to those responses; they leave the fill-out task but stay active (`delete_all_without_authorization.rb:22-30`, `NonResponses::CreateForPendingResponses`). The non-response appears in the timeline as "Non-respons geregistreerd", can be opened and edited later, and is exported with reason code and text (`app/models/data_export/non_response_serializer.rb:2`) and as `<quest>_non_response` on the response (`app/models/data_export/response_details.rb:24`). The reason list is the SBG/ROM non-response coding (`app/models/non_response.rb:1`). Tell the reader: register a reason when your organization reports ROM response rates; otherwise the cancelled list looks like an unexplained gap.

### F3. Only the "wel benaderd" reasons are offered here
Type: why
This dialog only offers the group "Patiënt is wel benaderd voor de ROM meting, maar:" (`RemovalButton.tsx:58-62`, `models/non_response.ts:3-15`). The "Non-Respons" button on a measurement offers the other group, "niet benaderd" (see non-respons page). The reader should know which route fits which situation: lists were sent and not returned → cancel here with a reason; client was never approached → use "Non-Respons" on the measurement.

### F4. Missing: undo for reordering, per-moment tables
Type: gap
After dragging, a button "Wijzigingen in volgorde terugdraaien" appears next to "Volgorde opslaan" (`PendingForRespondent.tsx:166-176`, `Timeline.json:27-28`). Each respondent and moment has its own table with its own save and delete buttons; order can only change within one moment. The drag handle is the two-arrows icon (release note `2025-03-28-aanpassen-klaarstaande-vragenlijsten.md`).

### F5. Columns are not described
Type: gap
Columns: "Vragenlijst", "Meting" (protocol > meting), "Invulbaar tot", "Klaargezet" ("<datum> door <naam>") (`PendingForRespondent.tsx:127-131`, `Timeline.json:20-26`). "Invulbaar tot" matters: since November 2026 every pending list has an end date (release note `2026-11-24-vragenlijsten-altijd-einddatum.md`), so a list may disappear on its own when it expires. Explain this so readers know they do not always need to cancel.

### F6. Cancelling does not delete invitations
Type: why
An invitation that was already created or scheduled is not removed here. A scheduled e-mail for a request with nothing left pending is skipped (`app/jobs/fill_out_request_callback_job.rb:13`), but an already printed letter still points to the code. Worth a sentence; the notifications page says the reverse (deleting an invitation keeps the lists).

### F7. No intro sentence; page opens with a screenshot
Type: structure
Add one sentence on when you come here (via "Aanpassen" on the overview) before the image.

### F8. Language
Type: language
"zeg je vinkjes" should be "zet je vinkjes". Heading "Verwijderen klaarstaande vragenlijsten" reads awkwardly; "Klaargezette vragenlijsten verwijderen". The page mixes "klaarstaande" and "klaargezette"; the UI uses "klaargezette". The dialog text itself uses "u" while the manual uses "je" (UI issue, not a docs fix).

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/epd/overview_pending_responses_page.png` | Manage page: header, per-respondent table, "Volgorde opslaan", "Verwijder geselecteerde" | ok: layout and labels match `PendingForRespondent.tsx`; the "Geen einddatum" values should no longer occur after the end-date change, retake when convenient | none |
| `/screenshots/epd/create-nonresponse-for-pending.png` | Remove dialog with "wel benaderd" reasons, "Annuleren", "Ja, verwijderen" | ok: matches `RemovalButton.tsx` and `non_responses.json` | none |
