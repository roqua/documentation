# Auto-protocollen

Page: `src/content/docs/docs/epd/measure/automatic_protocols.mdx`
Status: rewrite
Reader: A clinician who wants a client to receive questionnaires on a schedule (e.g. every 3 months, or a daily diary) without preparing each round by hand.

## Purpose
The page should explain what an automatic protocol does once started (prepares lists on its schedule, sends invitations and reminders, stops at an end date or when stopped), when to use it instead of a manual measurement, what you set at the start (respondent, e-mail, start moment, number of measurements, personalisations, template), and how to check and stop it later. It now has four short paragraphs, one outdated screenshot, and no "why".

## Findings

### F1. No "when to use this" and no explanation of what happens after starting
Type: why
Missing basics: once started, the subscription prepares lists for today immediately and then once per day on its schedule (`app/models/protocol_subscription.rb:100-124`); some protocols prepare all future lists at once (`prepare_all_measurements`, `protocol_subscription.rb:101-112`, `app/use_cases/protocols/subscribe.rb:38-40`), which makes them all appear under "Aankomende vragenlijsten". Invitations and reminders follow the protocol's notification rules. It ends on its own after the set number of measurements ("Laatste meting op <datum>") or when stopped. The timeline records the stop reason, including when the client unsubscribes via the link in an invitation (`frontend/apps/epd/src/locales/nl/activities.json:13-20`). Put the full story on a feature page ("Automatische protocollen") and keep this page to the screen.

### F2. Choosing the respondent is missing
Type: gap
When more than one respondent in the dossier can receive the protocol, a page "Nieuw automatisch protocol starten" asks "Voor wie wil je dit auto protocol starten?"; with exactly one, it skips straight to the form (`frontend/apps/epd/src/routes/$organizationKey.$dossierId/protocol_subscriptions.new.$autoProtocolId.tsx:44-90`). A respondent can have only one running subscription per automatic protocol; it then disappears from "Protocollen die gestart kunnen worden" (`app/controllers/epd/protocol_subscriptions_controller.rb:11-16`).

### F3. Form sections not described
Type: gap
The start form (old Rails page) has: "Vragenlijsten"; "Notificaties" with "In te vullen door" and an editable e-mail and/or mobile number; "Frequentie en moment" (Interval, "Klaargezette lijsten verlopen na", "Startmoment", "Aantal meetmomenten" / "Aantal meetdagen", or "Meetmomenten" for fixed schedules); optional "Personaliseer de vragen" and "Invulling templateteksten"; "Uitnodigen" with e-mail/SMS templates; and a preview of the invitation (`app/views/epd/protocol_subscriptions/new.html.haml`, `config/locales/epd_area/protocol_subscriptions.nl.yml`, `config/locales/models/protocol_subscription.nl.yml:24-41`, release note `2026-11-23-meetmomenten-vast-schema.md`). Explain what each controls, especially the number of measurements (sets the end date) and the template choice.

### F4. Consequences worth a warning
Type: why
- An e-mail address typed on the start form is saved to the client's dossier, not only to this subscription (`protocol_subscriptions_controller.rb:2,109`, `save_email`).
- Without a valid e-mail the form warns that the client gets no invitations and shows the login code you must pass on yourself (`protocol_subscriptions.nl.yml:25-29`).
- Without an invitation template the protocol cannot be started at all (`protocol_subscriptions.nl.yml:35`).
- A warning appears when the protocol itself has configuration problems (`protocol_subscriptions.nl.yml:38`, release note `2026-04-14-herinneringen-protocollen-vragenlijstmotor.md`).

### F5. Same-day claim is too strong
Type: outdated
"verschijnen de bijbehorende vragenlijsten ook meteen ... en gaat er meteen een uitnodiging de deur uit" holds only when the start moment is now. Starting prepares today's measurement with its own time (`protocol_subscription.rb:104`); if the start moment is later today, the lists show as "Vanaf <tijd> invulbaar" and the invitation goes out at that time. Rephrase.

### F6. Checking and stopping: new page exists
Type: gap
"Instellingen" on the overview opens the old page with "Stop automatisch protocol". That page links to a new version ("Probeer de nieuwe versie van deze pagina") with a timeline per measurement of prepared, completed, expired lists and sent invitations and reminders, and a "Stoppen..." button with confirmation "Er worden dan geen nieuwe vragenlijsten meer klaargezet." (`app/views/epd/protocol_subscriptions/show.html.haml:4,40-42`, `routes/.../protocol_subscriptions.show.$protocolSubscriptionId.tsx:42-83`, `locales/nl/ProtocolSubscriptions.json`, release note `2026-10-08-nieuwe-pagina-automatisch-protocol.md`). Say whether stopping also removes lists that are already pending (not verified in code; check `Protocols::Unsubscribe`). Also mention "Menu" → "Auto-Protocollen" as the place listing running and startable protocols.

### F7. Starting point is unclear
Type: structure
The page starts "Naast handmatige metingen staan kan een protocol ook auto-protocollen bevatten" and then "Selecteer het auto-protocol" without saying where. Open with: on "Nieuwe meting", expand a protocol; auto-protocols have a calendar icon (`features/Measure/Choose/AutoProtocolLink.tsx`).

### F8. Language
Type: language
"Naast handmatige metingen staan kan een protocol" is broken grammar. "abonnering" should be "abonnement". "ten alle tijde" should be "te allen tijde". Title "Auto-protocollen" while the UI says "automatisch protocol" in buttons and headings; pick one and use it consistently. "patiënt abonneren" is jargon; the UI says "starten".

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/epd/measure-autoprotocol.png` | Expanded protocol card with two measurements and one auto-protocol | ok: matches `ProtocolCard.tsx` / `AutoProtocolLink.tsx` | none |
| `/screenshots/dossier_autoprot2.png` | Start form "Auto Rom" with left icon sidebar, left protocol list, "Afdeling" dropdown, date 2014 | outdated: left sidebar and protocol side list are gone (`app/views/layouts/_navbar.html.haml`, `new.html.haml` has no side list); header now has "Nieuwe meting" and "Menu"; form body labels still match | `spec/features/screenshots/epd_spec.rb:356-357` |
