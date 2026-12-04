# Overzicht

Page: `src/content/docs/docs/epd/overview/index.mdx`
Status: update
Reader: A clinician who just opened a client dossier and wants to see what is pending, what is running and what happened recently, and act on it.

## Purpose
This is the home screen of a dossier. The page should explain what each section tells you about the client's measurement status and what you can do from it: fill out now on this device, change or cancel pending lists, check or stop running automatic protocols, open results. It describes the sections reasonably and screenshots are current, but it skips the actions on the screen and gets one fact wrong.

## Findings

### F1. Auto-protocol section shows start and end date, not the next measurement
Type: outdated
The text says you see "wanneer de volgende afname is". The card shows "<protocol> gestart voor <respondent>", a "Startdatum" badge and, if set, an "Einddatum" badge (`frontend/apps/epd/src/features/Timeline/ProtocolSubscriptions.tsx:55-70`, `locales/nl/Timeline.json:45-46`). Fix the sentence; point to the protocol page for the schedule.

### F2. "Nu invullen" is not explained
Type: gap
Each fill-out moment that is open now (or any moment for a professional respondent) has a "Nu invullen" button (`features/Timeline/FillOutMoment.tsx:28-36`). It starts the respondent's fill-out session in your own browser via `/epd/dossiers/:id/fill_out_sessions/start` (`helpers/LegacyRoutes.ts:118-123`). Explain when to use it (client in the room, handing over a tablet) and that answers are then stored as the respondent's, not yours.

### F3. Pending section: grouping, empty state and ordering
Type: gap
Lists are grouped per respondent per moment: "Nu invulbaar door X met code ..." or "Vanaf <datum> invulbaar door ..." (`locales/nl/Timeline.json:7-9`). The patient is listed first when several respondents have lists open now (release note `doc/release_notes/2025-05-07-patient-eerst-openstaande-vragenlijsten.md`). When nothing is pending the text is "Er staat momenteel niks ingepland voor nu of in de toekomst." and the "Aanpassen" button is hidden (`routes/$organizationKey.$dossierId/index.tsx:47-62`). The code shown is the respondent's login code; say that this is what you give a client who has no e-mail.

### F4. Auto-protocol "Aanpassen" and "Instellingen" lead to the old pages
Type: gap
"Aanpassen" opens the old list of running and startable protocols (`/epd/dossiers/:id/protocol_subscriptions`); "Instellingen" opens the old protocol page with the "Stop automatisch protocol" button and a link "Probeer de nieuwe versie van deze pagina" (`features/Timeline/ProtocolSubscriptions.tsx:31-53`, `app/views/epd/protocol_subscriptions/show.html.haml:4`, release note `2026-10-08-nieuwe-pagina-automatisch-protocol.md`). Mention both buttons and link to the auto-protocol page.

### F5. Timeline items: what the badges and buttons mean
Type: gap
"Recente activiteiten" shows completed questionnaires with "Risico"/"Aandacht" badges from the scoring, protocol and measurement badges, a respondent badge, and buttons "Uitkomsten" and "Openen"; invitations with "Bekijken"; reports; non-responses ("Non-respons geregistreerd", clickable to view and edit); auto-protocol start/stop with the stop reason (e.g. "door een medewerker", "via de afmeldingslink") (`features/Timeline/Activities/ResponseCompletedActivity.tsx:30-60`, `locales/nl/activities.json`). Older items load with "Toon oudere" (`Timeline.json:50`). Only clickable rows show a hand cursor (`2026-10-07-tijdlijn-klikbare-regels.md`). A short table of item types and what you can do with each would help.

### F6. Why: what to check here
Type: why
The page lists sections but not the questions a clinician answers here: did the client fill out what was sent, is an invitation stuck (bounced e-mail shows on the invitation, see notifications page), is an auto-protocol still running or was it stopped by the client via the unsubscribe link. One short "Waar gebruik je dit voor" paragraph would carry that.

### F7. Leftover commented-out text
Type: structure
Line 11 holds a JSX comment with an older description of the timeline. Remove it or reuse its content for F5.

### F8. Language
Type: language
"uit komt" should be "uitkomt". The page says "cliënt" while sibling pages say "patiënt"; pick one. Hints use a raw `<ul class="hints">`.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/epd/overview_pending_section.png` | "Aankomende vragenlijsten" with three moments, codes, "Nu invullen", "Aanpassen" | ok: matches `FillOutMoment.tsx` and `Timeline.json:3-10` | none |
| `/screenshots/epd/overview_autoprotocol_section.png` | "Actieve automatische protocollen" card with Startdatum/Einddatum and "Instellingen" | ok: matches `ProtocolSubscriptions.tsx:28-70` | none |
| `/screenshots/epd/overview_selfinit_section.png` | "Invulbaar op eigen initiatief" with one respondent and HoNOS-12 | ok: labels match `Timeline.json:31-35` | none |
| `/screenshots/epd/overview_timeline.png` | "Recente activiteiten" with completed list, invitation, auto-protocol start | ok: matches `activities.json` labels and badges | none |
