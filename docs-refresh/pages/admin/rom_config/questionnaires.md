# Vragenlijstenoverzicht

Page: `src/content/docs/docs/admin/rom_config/questionnaires.mdx`
Status: update
Reader: A ROM coordinator or researcher checking whether a questionnaire exists in RoQua, whether the organization may use it (licence), what changed in it recently, and which export columns it produces.

## Purpose
The page should help the reader decide whether a questionnaire can be added to a protocol (licence) and what data it yields (export fields, release notes per questionnaire). The single paragraph is partly outdated: licence status is now shown per organization, and the detail page with export fields and change history is not mentioned.

## Findings

### F1. Licence status is now per organization
Type: outdated
"Dit overzicht houdt geen rekening met speciale regelingen die u mogelijk heeft getroffen". The list and detail page now show "Gelicenseerd" / "Niet gelicenseerd" for this organization, and RoQua staff can grant or revoke a licence per organization (`app/views/admin/organizations/questionnaires/index.html.haml:30-34`, `show.html.haml:13-28`, `config/locales/admin_area/questionnaires.nl.yml`). For unlicensed ones: "Neem contact op met %{licensor} om een licentie ... te verkrijgen." Explain the consequence: without licence a questionnaire cannot be added/reactivated in a measurement (`config/locales/models/measured_questionnaire.nl.yml` `no_license`).

### F2. Search, filter and sort not mentioned
Type: gap
Search "Zoeken op naam of omschrijving"; sort "Sorteer op naam" / "Sorteer op laatste wijziging"; filter "Toon alle vragenlijsten", "Toon alle vragenlijsten voor <organisatie>", "... die op dit moment kunnen worden klaargezet" (`questionnaires.nl.yml` `order`, `filter`). Columns: Key, Naam, Licentie, Laatste wijziging.

### F3. Detail page undocumented
Type: gap
Clicking a questionnaire shows licence, short description, linked protocols, description, outcome description, "Release notes" per questionnaire version, and "Exportvelden" (Scores, Vraagvariabelen, Vlaggen, Tekstvariabelen with Kolomnaam/Omschrijving/Type), plus "Open voorbeeld" (`show.html.haml`). Exportvelden answers the researcher's question "which columns will I get" without downloading a codebook. Linked protocols only list measurements where the questionnaire is active (`doc/release_notes/2026-10-29-inactieve-items-in-admin.md`).

### F4. Custom questionnaires are hidden unless in a protocol
Type: why
The app's own info text: custom questionnaires not currently in a protocol are left out (`questionnaires.nl.yml` `info_text`). Mention so readers do not assume a custom list is missing.

### F5. Screenshot comment is stale
Type: screenshot
The MDX comment says a screenshot would be empty. The page now has enough structure (filters, licence badges, detail page) to be worth a screenshot; no generator spec exists.

### F6. Language
Type: language
Title "Vragenlijstenoverzicht" vs menu "Vragenlijstoverzicht". "gelicenceerde" should be "gelicentieerde" (the app itself writes "Gelicenseerd", also misspelt). Uses "u".

## Screenshots

None
