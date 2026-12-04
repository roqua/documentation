# ROM-config

Page: `src/content/docs/docs/admin/rom_config/index.mdx`
Status: rewrite
Reader: A ROM coordinator setting up or changing what staff can prepare for patients.

## Purpose
This group is where the organization's ROM is configured: which questionnaires exist, which protocols and measurements staff see, how invitations and reports look, and how they are filtered per department. The index page should explain how these pieces fit together (protocol → measurement → questionnaire; templates and departments attach to protocols) and in which order to set them up. It is currently empty (frontmatter only).

## Findings

### F1. Empty index page
Type: structure
The file has only frontmatter. Either add a short overview with the relationships and a suggested setup order, or drop the page and let the sidebar group stand alone. The protocols index already has a good one-paragraph model in the app: "Protocollen bepalen welke vragenlijsten worden afgenomen en wanneer. Elk protocol bevat een of meer metingen (groepen vragenlijsten). ... De volgorde van protocollen hier bepaalt de volgorde in het EPD." (`config/locales/admin_area/protocols.nl.yml` `explainer`). Reuse that.

### F2. Group contents differ from the app
Type: structure
App order (`_admin_redesign_sidebar.html.haml:39-46`): Vragenlijstoverzicht, Protocollen, Afdelingen, Uitnodigingstemplates, Rapporttemplates, Aanmeldpaginas, Extra dossiergegevensvelden. Docs: all children have the same sidebar order (3029900), so they sort by title, and "Voorinvullers" is a separate subfolder although it is a section inside a measured questionnaire. Aanmeldpaginas and Extra dossiergegevensvelden have no page. Give the children explicit orders matching the app, and consider moving Voorinvullers under Protocollen.

### F3. Inactive vs delete is a cross-cutting concept
Type: why
Protocols, measurements, questionnaires in a measurement, departments and templates are all made inactive rather than deleted ("Maak inactief"/"Maak actief"), because history refers to them (`protocols.nl.yml` `deactivate_confirm`; `teams_controller.rb:41-48`; `notification_templates_controller.rb:67-75`). Explain that once here instead of on every page, including the exception that templates "deleted" with the trash icon cannot be reactivated from the UI (see invitation/report template findings).

## Screenshots

None
