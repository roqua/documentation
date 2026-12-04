# Protocollen

Page: `src/content/docs/docs/admin/rom_config/protocols.mdx`
Status: rewrite
Reader: A ROM coordinator who builds or changes protocols and measurements, decides which questionnaires staff can prepare, and sets per-questionnaire options such as preselection, recently-completed timespan and anonymisation.

## Purpose
Protocols are the core of the ROM configuration: their order and contents are what EPD staff see when preparing questionnaires, and several measured-questionnaire options change what ends up in the export and ORU. The page should explain the protocol → measurement → questionnaire model, every option with its consequence, and why things are made inactive instead of deleted. It currently describes an older UI (trash buttons, arrow ordering, wrench dialog) and covers only two of about a dozen questionnaire options.

## Findings

### F1. Delete/restore is now "Maak inactief"/"Maak actief"
Type: outdated
There is no trash button on protocols or measurements. A protocol or measurement page has "Maak inactief" / "Maak actief" (`app/views/admin/organizations/protocols/_protocol_header_and_tabs.html.haml:21-24`, `measurements/show.html.haml:12-15`, `config/locales/admin_area/protocols.nl.yml` `deactivate`). Blocks: a protocol used by an active auto protocol cannot be deactivated ("Maak eerst het automatische protocol inactief", `config/locales/models/protocol.nl.yml:8`); a measurement scheduled in any auto protocol of the protocol cannot be deactivated (`Protocols::DeactivateMeasurement`, `app/use_cases/protocols/deactivate_measurement.rb:20-24`). The existing explanation why protocols are never truly deleted is good; keep it.

### F2. Protocol index changed
Type: outdated
Buttons "Nieuw protocol", "Alfabetisch sorteren" ("Import JSON" only for RoQua staff); search "Zoeken op naam of omschrijving"; department filter "Alle teams"; columns Naam (+omschrijving), Metingen, Automatische protocollen, Uitnodigingstemplates (with "+ n" generic ones), Rapporttemplates, Status; drag handle to reorder (`protocols/index.html.haml`). Measurements are counts, not clickable names. The app explainer states "De volgorde van protocollen hier bepaalt de volgorde in het EPD." (`protocols.nl.yml` `explainer`). That consequence belongs on the page.

### F3. Protocol page has tabs
Type: gap
Tabs: Metingen, Automatische protocollen, Uitnodigingstemplates, Rapporttemplates, Afdelingen, each with a count (`_protocol_header_and_tabs.html.haml:26-31`). Protocol form fields: key, Naam, Beschrijving, "Uitnodigingen worden ook als bcc verstuurd naar" (`protocols/_form.html.haml:5-8`). The key can be set only once; app hint explains why (API and SQLite filtering, `protocols.nl.yml` `key_hint_html`). Auto protocols have no admin doc page at all; the EPD page `epd/measure/automatic_protocols.mdx` covers only the staff side.

### F4. Duplicate and merge exist but are RoQua-only
Type: gap
"Dupliceer" and "Protocol samenvoegen" (moves all measurements, responses, auto protocols and notifications to the target and deactivates the source, irreversible) are shown to RoQua staff only (`_protocol_header_and_tabs.html.haml:15-19`, `protocols.nl.yml` `merge_*`, `doc/release_notes/2026-01-29-verwijderverzoeken-protocollen-samenvoegen.md`). Say "ask RoQua" so admins know it is possible.

### F5. Measurement fields not documented
Type: gap
Measurement form: key (once), Naam, Beschrijving (up to 1000 chars), "Alleen beschikbaar voor automatisering", "Eigen initiatief knop", "Exporteer PII voor anonieme antwoorden" (`measurements/_form.html.haml:5-16`, `config/locales/models/measurement.nl.yml`). "Alleen beschikbaar voor automatisering" means staff cannot prepare these questionnaires manually nor assign the measurement afterwards (`protocols.nl.yml` `only_for_automation_hint_html`). "Eigen initiatief knop" is the setting that `docs/features/self-initiables.mdx:21-24` says is "nog niet beschreven" here; document it and link back.

### F6. Adding and ordering questionnaires changed
Type: outdated
"Onderaan ... extra lijsten toe te voegen" and "Met de pijltjes" are gone. Now: "Vragenlijst toevoegen" opens a search where several questionnaires can be selected; questionnaires without licence show "Geen licentie" (`protocols.nl.yml` `measured_questionnaires.add_trigger`, `not_licensed`); ordering by drag handle (`measurements/show.html.haml:44-46`). Table columns: name, Key, Respondenten, Status. Click the name to edit; there is no edit icon (so `<Icon name="edit_icon" />` is outdated).

### F7. Removing a questionnaire from a measurement
Type: why
"Definitief verwijderen" only appears when the questionnaire has no responses in this measurement; otherwise only "Maak inactief" (`measured_questionnaires/edit.html.haml:17-24`). Inactive means staff no longer see it when preparing ("Vragenlijst inactief gemaakt, waardoor behandelaren deze niet meer zien bij het klaarzetten."). Reactivating a licensed questionnaire requires a licence (`config/locales/models/measured_questionnaire.nl.yml` `no_license`).

### F8. Most measured-questionnaire options are undocumented
Type: gap
Edit page fields (`measured_questionnaires/_form.html.haml`, labels `config/locales/models/measured_questionnaire.nl.yml`):
- "Overschrijf naam" (needed to use the same questionnaire twice in one measurement), "Overschrijf korte beschrijving lijst".
- "Standaard aangevinkt" (documented, but explain the interaction: recently completed lists are not preselected).
- "Antwoorden verbergen in interface / geen oru" and "Responses anonimiseren in csv-export / geen oru", defaulting to the questionnaire's own setting. These change what staff see, what ORU sends, and blank `patient_id` in the export (`app/models/data_export/response_details.rb`). High-impact; needs a clear explanation, ideally on a feature page about anonymous questionnaires.
- "Tijdspanne" with units uren/dagen/weken/maanden; empty means never "recent".
- Fieldset "Customization": "Medewerkers mogen vlaggen en variabelen aanpassen tijdens klaarzetten", text variable defaults and flag defaults.
- Fieldset "Alleen door RoQua-medewerkers in te stellen": "Overschrijf beschikbaar onder tabjes", "koppel responses aan respondent".
Below the form: "Voorinvullers" and "Acties na invullen" (`edit.html.haml:28-80`). Acties na invullen has no doc page.

### F9. The app links to this page's "#vragenlijsten" anchor
Type: structure
The red expert-options warning links to `https://docs.roqua.net/docs/admin/rom_config/protocols/#vragenlijsten` (`config/locales/admin_area/protocols.nl.yml` `expert_options_warning_html`). `docs/features/recently-completed.mdx` links to `#tijdspanne`. Keep both anchors in a rewrite, and actually explain the expert options under that heading; today the target section says nothing about them.

### F10. Recently-completed content duplicates the feature page
Type: structure
The "Tijdspanne" section and EPD screenshot explain EPD behaviour. That belongs on `docs/features/recently-completed.mdx`. Keep a short description of the field here and link.

### F11. Screenshot of EPD contradicts the text
Type: screenshot
`epd_recently_answered_fixed_questionnaires.png` shows AUDIT (completed 23 September 2014) ticked in the main list, while the text says recent lists appear separately and are never preselected. It is also the old EPD UI; the generator now targets the new fill-out wizard which has a separate "recent nog ingevuld" list (`frontend/apps/epd/src/locales/nl/FillOutWizard.json:29-35`). Regenerate.

### F13. "Acties na invullen": the config side, and cross-links with the EPD
Type: gap
The page doesn't mention "Acties na invullen" at all. An action is set on a questionnaire within one measurement (`MeasuredQuestionnaire has_many :response_callbacks`), not on the questionnaire itself: when a condition holds (a certain answer chosen), RoQua adds a measurement to the fill-out session or starts an automatic protocol (`app/models/response_callbacks/`). Explain what ROM coordinators can set up here and why they'd use it.
The EPD side is already written: the info panel and the Medewerker "Invullen…" section on `epd/measure/measurements/index.mdx` (anchor `#de-tabel`), and "kan ook vanzelf starten" on `epd/measure/automatic_protocols.mdx`. Once this section exists, link it from those places, and link back from here to the EPD pages.

### F12. Language
Type: language
"alwaar" is archaic. Mixes "u" (line 32) with impersonal style. Uses "lijsten" and "vragenlijsten" interchangeably. "Verwijderde protocollen" should become "inactieve protocollen" throughout to match the UI.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/admin_protocols_index.png` | Old navbar, list with measurement names, Afdelingen column, trash buttons, "Volgorde opslaan" | outdated: counts per column, Status, drag reorder, no trash | `spec/features/screenshots/admin_protocols_editing_spec.rb` |
| `/screenshots/admin_protocols_measurements.png` | Old protocol edit form (Naam, Beschrijving, Automatisch, Actief) above "Metingen" | outdated: protocol page now has tabs; no Automatisch/Actief checkboxes | `spec/features/screenshots/admin_protocols_editing_spec.rb` |
| `/screenshots/admin_recently_answered_questionnaires_timespan.png` | Modal dialog over old measurement page with Tijdspanne, Standaard aangevinkt, expert block | outdated: now a full edit page with more fields (anonymisation, customization) and prefiller/callback sections | `spec/features/screenshots/admin_recently_answered_questionnaires_spec.rb` |
| `/screenshots/epd_recently_answered_fixed_questionnaires.png` | Old EPD questionnaire selection, AUDIT ticked | outdated: old EPD UI; contradicts text (see F11) | `spec/features/screenshots/epd_recently_answered_questionnaires_spec.rb` |
