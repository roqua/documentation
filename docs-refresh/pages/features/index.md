# Functies van RoQua

Page: `src/content/docs/docs/features/index.mdx`
Status: update
Reader: A beheerder or medewerker who wants the whole story of one feature, from setup to data, across modules.

## Purpose
The page explains why feature pages exist and fixes their structure. It does that well. It falls short as an index: half the listed features are empty stubs, and several cross-module topics that the screen pages now try to explain are not listed.

## Findings

### F1. Listed pages are stubs
Type: structure
Two of the four listed features lead to placeholder pages: "Antwoorden overnemen uit een vorige invulling" and "Labbepalingen automatisch invullen". Both can now be written from the code (see their findings files). Until then, hide them or mark them as "nog niet beschreven".

### F2. Only one page follows the structure
Type: structure
`self-initiables.mdx` follows the six-part structure described here. `recently-completed.mdx` is a single paragraph. Sidebar order is uneven too: the other pages use `order: 4990000` and self-initiables has no order.

### F3. Missing feature pages
Type: gap
These topics span modules and are now scattered over screen pages:
- **Rapporten**: template in admin, wizard in the EPD, visibility in the portal, ONS archive.
- **Cliëntportaal and wachtwoordaccount**: setting or right, "Beheer login", the client's 2FA, what the client sees, stopping a protocol.
- **Demografie en normgroepen**: overrides in the EPD, scoring, the interpretation line in Uitkomsten, gender and birth_year in the export.
- **Non-respons**: by hand or automatic when the einddatum passes (code 04), and reason codes in the data.

### F4. Routing duplicated with the manual's start page
Type: structure
"Waar begin je?" repeats "Op functie / Op module" from `docs/index.mdx`. Keep it in one place.

## Screenshots

None
