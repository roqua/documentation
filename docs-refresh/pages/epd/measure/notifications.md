# Uitnodigingsbrieven

Page: `src/content/docs/docs/epd/measure/notifications.mdx`
Status: update
Reader: A clinician or secretary who needs to (re)send an invitation for lists that are already pending, by e-mail or on paper.

## Purpose
The page should explain when you need this separate screen (no invitation was chosen while preparing, a letter got lost, the e-mail address was wrong), that an invitation covers everything pending for that respondent rather than specific lists, and how to tell afterwards whether it arrived. The four steps are described, but step 3 is empty, the creation button is not named, and delivery status is not covered.

## Findings

### F1. Step 3 has no text; the "Aanmaken" button is not mentioned
Type: gap
Step 3 "Voorbeeld & versturen" shows the respondent with a "Bewerken" button, warnings, and a preview; you then click "Aanmaken" (`frontend/apps/epd/src/features/Notifications/PreviewNotificationTemplate.tsx:96-104`, `locales/nl/common.json` create). Creating does not send anything yet; sending happens on the next page with "Verstuur e-mail". Say this explicitly, because the step title suggests it sends.

### F2. Warnings on step 3
Type: gap
Two warnings can appear under "Let op": no lists pending for this respondent, and the client's first or last name is unknown so the letter will say "Beste ..." (`PreviewNotificationTemplate.tsx:108-150`, `locales/nl/Notifications.json:13-14`). Both are pitfalls readers hit.

### F3. Delivery status on the invitation page is missing
Type: gap
Since August 2026 the invitation page shows each sent notification with its status, "niet bezorgd" with a reason such as "postbus bestaat niet" or "postbus vol", and a warning when an earlier e-mail to this respondent bounced (`features/Notifications/show/NotificationTransmissions.tsx`, `EmailActions.tsx:166-184`, `Notifications.json:6-8, 41-60`, release notes `2026-08-18-niet-bezorgde-notificatie-zichtbaar.md`, `2026-08-18-verzendpogingen-notificaties.md`). This answers "did the client get it?" and belongs on this page. Also: "Verstuur e-mail" is disabled for 10 seconds after sending, and disabled when there is no e-mail or nothing pending (`EmailActions.tsx:66-80`). Downloads: "PDF" and "Word"; "Print" (`Notifications.json` show.*). SMS invitations show a separate view (`routes/.../notifications.show.$notificationId.tsx:62-77`).

### F4. Why: an invitation is per respondent, not per list
Type: why
The respondent picker shows how many lists are pending ("N in te vullen vragenlijsten") and warns in orange when none are (`ChooseRespondent.tsx:28-36`). The invitation's link and code let the respondent fill out everything pending for them. Tell the reader that the invitation does not "contain" particular lists, so sending a second invitation is a reminder, not a second set of lists. Mention that the link may go via the organization's own website (release notes `2026-09-24-link-in-uitnodigingen-via-eigen-website.md`, `2026-09-28-inlogadres-in-uitnodigingen.md`).

### F5. Template list: filters and what "algemeen" means
Type: outdated
Only templates meant for the chosen respondent type are listed (`routes/.../notifications.new.tsx:70-78`). Filters: "Zoek:", "Filter op team:" (pre-set to your own department), "Filter op protocol:" (`ChooseNotificationTemplate.tsx:30-90`). The first group "Algemene templates" holds templates that are not limited to specific protocols, rather than templates "gemarkeerd als algemeen" (`features/Notifications/helpers.ts:52-58`).

### F6. Broken cross-reference
Type: structure
"zie de sectie 'Klaarzetten of invullen vragenlijsten'" refers to a section that does not exist. Link to `/docs/epd/overview/pending-responses` instead.

### F7. Placement
Type: structure
The page sits under "Vragenlijsten afnemen" but is reached via "Menu" → "Uitnodigingsbrieven" (`config/locales/common/navbar.nl.yml`, `app/models/organization_navbar.rb:49-55`). Fine to keep, but say in the first line that this is the separate menu item, and link from klaarzetten (letter option leads to the same invitation page).

### F8. Language
Type: language
"uitnodingsbrieven" is a typo. "naar wie je de brief wil versturen" should be "wilt". "Menu -> Uitnodigingsbrieven" uses an ASCII arrow; use "Menu → Uitnodigingsbrieven" or bold. The title says "brieven" but most invitations are e-mails; the menu label is fixed, so explain it once.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/epd/notifications-create1.png` | Step 1 accordion with two respondents and "Kies" | ok: matches `notifications.new.tsx` and `Notifications.json` createForm | none |
| `/screenshots/epd/notifications-create2.png` | Step 2 with Zoek, team and protocol filters, "Algemene templates" | ok: matches `ChooseNotificationTemplate.tsx` | none |
| `/screenshots/epd/notifications-create3.png` | Step 3 respondent block and e-mail preview | ok: matches `PreviewNotificationTemplate.tsx`; does not show the "Aanmaken" button, crop lower when retaking | none |
| `/screenshots/epd/notifications-show.png` | Invitation page, never sent, with Verstuur e-mail, PDF, Word, Print, Verwijderen | ok: labels match `Notifications.json` show.*; add a second shot of a sent/bounced invitation for F3 | none |
