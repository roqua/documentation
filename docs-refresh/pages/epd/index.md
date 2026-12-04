# EPD-module

Page: `src/content/docs/docs/epd/index.mdx`
Status: update
Reader: A clinician or secretary who opens RoQua from the EPD for the first time and wants to know what the module is for and where things are.

## Purpose
The landing page of the EPD manual. It should explain how you get into RoQua (always via the EPD, always for one client dossier), what the fixed parts of every screen are (dossier header, "Nieuwe meting", "Menu"), and route the reader to the right subpage for the task at hand. It now has two sentences and no links.

## Findings

### F1. No orientation of the screen chrome
Type: gap
Every EPD screen has the same header: client name, EPD-id and birth date, a pencil button to the client data page, a refresh button that re-reads client details from the EPD (only for EPD-sourced dossiers), an "Overleden" label when applicable, the "Nieuwe meting" button (also `Ctrl/Cmd+M`), and a "Menu" dropdown (`frontend/apps/epd/src/components/PageHeader/index.tsx:22-80`, `CurrentDossierInfo/index.tsx:24-60`). The manual describes none of this anywhere in my pages. This page is the natural place, with one current screenshot of the header.

### F2. No map of the menu
Type: gap
The "Menu" dropdown groups items as: Overzicht, Cliëntgegevens; "Data verzamelen": Auto-Protocollen, Vragenlijsten, Uitnodigingsbrieven, Sociale netwerken; "Analyse": Uitkomsten, Rapporten; then "Mijn gegevens en instellingen", "Taal wijzigen", "Overzicht van alle vragenlijsten", "RoQua handleiding", "RoQua helpdesk e-mailen", "Aankondigingen" (`app/models/organization_navbar.rb:8-60`, `config/locales/common/navbar.nl.yml`, `frontend/apps/epd/src/components/PageHeader/NavigationMenu.tsx:43-115`). A short table "I want to... → go to..." with links to the subpages would serve this reader better than the current single sentence.

### F3. Link to the feature pages
Type: structure
The page does not point to `docs/features/` at all. Add a line that the "why" for cross-module features lives there.

## Screenshots

None
