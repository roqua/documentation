# Coverage gaps

How this was produced: inventory built from the navigation code in `roqua` (EPD menu: `app/models/organization_navbar.rb` + `frontend/apps/epd/src/components/PageHeader/NavigationMenu.tsx`; admin sidebar: `app/views/layouts/_admin_redesign_sidebar.html.haml` + user menu; respondent side: `config/routes.rb` `fill_out`/`client` namespaces + `frontend/apps/client/src/routes`), labels from `config/locales/**` and `frontend/apps/epd/src/locales/nl`. Docs pages were matched by title and headings only. Release notes: all non-`internal` notes in `doc/release_notes/` dated 2024-01 to 2026-12.

Paths in the Docs column are relative to `src/content/docs/docs/`.

## EPD module

| Screen / feature (NL label) | Where in the app | Docs | Priority | Note |
|---|---|---|---|---|
| "Overzicht" (timeline: "Aankomende vragenlijsten", "Actieve automatische protocollen", "Recente activiteiten") | Menu > Overzicht, or the logo | covered: `epd/overview/index.mdx` | | |
| "Klaargezette vragenlijsten beheren" | Overzicht > "Aankomende vragenlijsten" > "Aanpassen" | covered: `epd/overview/pending-responses.mdx` | | |
| "Invulbaar op eigen initiatief" | Overzicht section + "Eigen initiatief toestaan" in the fill-out wizard | covered: `features/self-initiables.mdx` | | The page's "Nog uit te zoeken" list can now be answered: the switch is the "Eigen initiatief" checkbox on the meting form in Admin (`show_self_initiable_ui`). |
| "Nieuwe meting" (search/filter protocols, measurements, questionnaires) | Button in the header (also Ctrl/Cmd+M); Menu > "Vragenlijsten" opens it filtered on measurements | covered: `epd/measure/index.mdx` | | Text still says "Automatische protocollen: TODO". |
| "Klaarzetten…" | Nieuwe meting > meting > Klaarzetten | covered: `epd/measure/measurements/klaarzetten.mdx` | | |
| "Direct invullen" (interview / overnemen van papier) | Nieuwe meting > meting > Direct invullen | covered: `epd/measure/measurements/direct-invullen.mdx` | | Paper date can no longer be in the future (2026-08-21). |
| "Non-respons" (create, and view/edit an existing one from the timeline) | Fill-out wizard; timeline item | partly: `epd/measure/measurements/non-respons.mdx` | low | Only creation is described. |
| "Auto-Protocollen" page (active, "Afgelopen en gestopte automatische protocollen", "Nieuw automatisch protocol starten", detail page) | Menu > Data verzamelen > Auto-Protocollen | partly: `epd/measure/automatic_protocols.mdx` | high | Only start/stop from Nieuwe meting is described. Missing: the menu page, the detail page (respondent, template, "Personalisaties"), the new detail page with timeline (2026-10-08), "Meetmomenten" for fixed schedules (2026-11-23). |
| "Uitnodigingsbrieven" (create) | Menu > Data verzamelen > Uitnodigingsbrieven | covered: `epd/measure/notifications.mdx` | | |
| Notification detail ("Notificatie details": delivery status, sent attempts, bounce reason) | Click a notification in the timeline | partly: `epd/measure/notifications.mdx` (step 4) | medium | Delivery status and attempts are new (2026-08-18). Clinicians will see "niet bezorgd" and need to know what to do. |
| "Sociale netwerken" | Menu > Data verzamelen (only when RoQua has set up an interview for the organization) | none | medium | New 2026-11-18. Used with the Petra research project. |
| "Uitkomsten" (tabs "Overzicht", "Schalen", "Grafieken", "Antwoorden", "Uitleg") | Menu > Analyse > Uitkomsten | partly: `epd/outcome.mdx` | medium | "Overzicht" and "Uitleg" tabs are not described. Radar chart can show older fill-outs (2026-10-06). |
| "Rapporten" (old flow, report detail, "Opnieuw genereren", print, PDF) | Menu > Analyse > Rapporten | partly: `epd/reports.mdx` | medium | Says the button is "bovenaan de timeline" and download is Word. Both outdated (see below). |
| "Rapporten (nieuw)" (3-step wizard: template, answers, preview; "zichtbaar voor de patiënt in het portaal") | Menu > Analyse > Rapporten (nieuw) | none | high | Major release note 2026-09-17. PETRA reports now land on this report page (2026-12-01). |
| Modules (research projects, e.g. PETRA, DigiCGT) | Menu > Modules (one item per research project) | none | medium | Many 2025–2026 notes on PETRA (mood questions, end time, reports). Only "Expertmodules: PETRA" in the measure filter list mentions it. |
| Completed response detail (answers, PDF, "Antwoorden aanpassen", delete, normgroup choice) | Click a completed questionnaire in the timeline | partly: `admin/users.mdx` (only as rights) | medium | No EPD page describes this screen. |
| "Cliëntgegevens" / "Dossiergegevens" | Pencil icon top-left, or Menu > Cliëntgegevens | covered: `epd/client-data.mdx` | | |
| "Demografische gegevens" incl. "Aanspreekvorm / voornaamwoorden" | Cliëntgegevens > Demografische gegevens | partly: `epd/client-data.mdx` | medium | Pronouns (2026-07-12) and "afwijkende geboortedatum" not described. Pronouns affect invitation letters. |
| Respondenten toevoegen / "Respondent bewerken" | Cliëntgegevens > Respondenten | covered: `epd/client-data.mdx` | | |
| "Inloggegevens beheren" (client portal account: invite, activate, deactivate, reset authenticator, reset password) | Cliëntgegevens > respondent > Inloggegevens beheren | partly: `epd/client-portal-login.mdx` | medium | Reset options (2026-11-09) and the per-user right (2026-09-17) are missing. Docs call the button "beheer login". |
| "Extra gegevens" (dossier metadata fields) | Cliëntgegevens > Extra gegevens | none | medium | Only shown when the organization defines "Extra dossiergegevensvelden". |
| "Mijn gegevens en instellingen" (name, e-mail, phone, language, "Ontvang een e-mail wanneer een vragenlijst die ik heb klaargezet wordt ingevuld") | Menu > Mijn gegevens en instellingen | partly: `epd/first_use.mdx` | medium | Docs point to an icon "linksonder" and a "Medewerker Updaten" button. The e-mail-on-completion option (2025-07-30) is not described. |
| Afdeling (team) selection | "Afdeling" filter on Nieuwe meting; old dropdown only on legacy pages when `deprecated_team_selector_visible` | covered: `epd/measure/index.mdx` | | `epd/first_use.mdx` still describes the dropdown at the top. |
| "Taal wijzigen" | Menu > Taal wijzigen | none | low | Added 2025-02-25. |
| "Overzicht van alle vragenlijsten" (list + detail) | Menu > Overzicht van alle vragenlijsten | none | low | Now the new page (2026-02-25). |
| "Aankondigingen" (+ unread indicator in header) | Menu > Aankondigingen | none | low | |
| "RoQua handleiding", "RoQua helpdesk e-mailen" | Menu | n/a | | Links only. Support mail now includes the EPD-id (2026-02-18). |
| Dossier refresh button / sync status | Header, next to client name | none | low | Removed for dossiers without EPD link (2026-04-15). |
| "Test-hulpmiddelen" > "Labuitslagen" | Menu, only for EPD users with right "Toegang tot testtools" | none | low | Relates to the empty `features/lab-results.mdx`. Likely used by functional admins, not clinicians. |
| Design system pages (`/design`) | Direct URL only | none | staff-only | Developer pages. |

## Beheermodule

| Screen / feature (NL label) | Where in the app | Docs | Priority | Note |
|---|---|---|---|---|
| Account activation, first login | E-mail link | covered: `admin/index.mdx` | | |
| Organization switcher | Sidebar top, dropdown with org name | none | low | |
| "Overzicht" (dashboard) | Sidebar top | partly: `admin/overview.mdx` | low | Page now shows announcements, not statistics. |
| "Statistieken" (4 weken / 12 maanden / hele looptijd; completions, SMS, e-mail, per vragenlijst) | Sidebar top | none | medium | Renewed 2026-11-25. |
| "Release notes" + "Ontvangers beheren" | Sidebar top | covered: `admin/other/release_notes.mdx` | | Docs say "Overig → Release notes". It is now a top-level item. |
| "Dossiers" (internally managed dossiers) | Dossiers > Dossiers (only if `internally_managed_dossiers_enabled`) | covered: `admin/dossiers.mdx` | | Headings use "Ongekoppelde dossiers" and "Open EPD"; buttons are now "Open"/"Bewerk". |
| Dossiers "Importeren" / "Exporteren" (Dossier importbestanden, dossier CSV export) | Dossiers > Dossiers > Importeren / Exporteren | partly: `admin/other/medo_migratie.mdx` | medium | Only named in the Medo table. Excel "CSV UTF-8" now works (2026-11-15). |
| "Uitnodigen in bulk" | Dossiers > Uitnodigen in bulk | none | high | Three steps since 2026-09-15; per-dossier result (2026-09-08); choose respondent types (2026-10-28). Research orgs coming from Medo depend on it. |
| "Automatische protocollen in bulk starten" | Dossiers > Automatische protocollen in bulk starten | none | high | Skips dossiers with a running protocol (2026-09-08). |
| "Dossiers omnummeren/samenvoegen" | Dossiers > Dossiers omnummeren/samenvoegen | covered: `admin/other/dossier_epd_id_changes.mdx` | | Docs place it under "Overig". |
| "Verwijderingsverzoeken" | Dossiers > Verwijderingsverzoeken | none | medium | Org admins create requests; RoQua enacts them (`enact` is root-only). |
| "E-mailfouten" | Dossiers > E-mailfouten | none | medium | Explains why invitations bounce. Pairs with the new notification delivery status. |
| "Vragenlijstoverzicht" (list, detail, licence status) | ROM-config > Vragenlijstoverzicht | covered: `admin/rom_config/questionnaires.mdx` | | Granting/revoking a licence is root-only. |
| "Protocollen" list + "Metingen" tab | ROM-config > Protocollen | covered: `admin/rom_config/protocols.mdx` | | Missing small things: filter, "alfabetisch sorteren", deactivation warning (2026-10-08), kenmerk/key. |
| Meting form (incl. "Eigen initiatief" checkbox, "always all free questionnaires") | Protocol > Metingen > meting | partly: `admin/rom_config/protocols.mdx` | medium | The self-initiable switch is what `features/self-initiables.mdx` says is undocumented. |
| Vragenlijst-in-meting settings ("Standaard aangevinkt", "Tijdspanne", override name, hide values from professionals, flag/textvar defaults, deactivate vs delete) | Protocol > meting > edit icon at a questionnaire | partly: `admin/rom_config/protocols.mdx` | medium | Docs mention reorder "met de pijltjes"; it is drag-and-drop now. Hiding instead of deleting since 2025-02-06. |
| "Voorinvullers" | Same screen, section Voorinvullers | covered: `admin/rom_config/prefillers/index.mdx` | | |
| "Acties na invullen" (follow-up questionnaires, start auto protocol, ordering) | Same screen, section Acties na invullen | none | medium | Order now configurable (2026-10-23). |
| "Automatische protocollen" (configure schedule, reminders, notification template, active subscription count, import JSON) | Protocol > tab Automatische protocollen | none | high | No admin page explains how an auto protocol is configured. Count of active subscriptions added 2026-11-16. |
| Protocol tabs "Uitnodigingstemplates", "Rapporttemplates", "Afdelingen" | Protocol > tabs | partly: `admin/rom_config/departments.mdx`, `admin/rom_config/invitation_templates.mdx` | low | Linking moved to protocol tabs. |
| Protocol "Export JSON", "Dupliceren", "Samenvoegen", "Import JSON" | Protocol page actions | none | staff-only | Buttons only shown to root users. |
| "Afdelingen" | ROM-config > Afdelingen | covered: `admin/rom_config/departments.mdx` | | |
| "Uitnodigingstemplates" (edit, SMS preview, history/versions, variables such as `{{login_url}}` and afmeldlink) | ROM-config > Uitnodigingstemplates | partly: `admin/rom_config/invitation_templates.mdx` | medium | Redesigned 2026-05-06. Lists only 4 respondent types. |
| "Rapporttemplates" | ROM-config > Rapporttemplates | covered: `admin/rom_config/report_templates.mdx` | | Word download is gone (see below). |
| "Aanmeldpagina's" (self-registration pages, "Aanmelden" and "Opnieuw inloggen na registratie" URLs) | ROM-config > Aanmeldpaginas | none | medium | Research/DigiCGT use. |
| "Extra dossiergegevensvelden" | ROM-config > Extra dossiergegevensvelden | none | medium | Feeds "Extra gegevens" in the EPD and template variables. |
| "SQLite export" | Data > SQLite export | none | medium | Own menu item since 2025-03-24. Only named in `admin/users.mdx`. |
| "Nachtelijke CSV export" (diff, codebook) | Data > Nachtelijke CSV export | covered: `admin/data_exports.mdx` | | Test dossiers excluded by default (2026-09-14, major). |
| "Aangevraagde Exportbestanden" (dossier export, latest score per week) | Data > Aangevraagde Exportbestanden | none | low | |
| "Response Import Bestanden" | Data > Response Import Bestanden | none | low | Needs right "Responses importeren". Probably done with RoQua. |
| "Authenticatietokens" | Integratie > Authenticatietokens | covered: `admin/integration/sso_tokens.mdx` | | Page title "Single sign-on tokens" differs from menu label. |
| "API-tokens" | Integratie > API-tokens | covered: `admin/integration/api_tokens.mdx` | | |
| "Certificaten" | Integratie > Certificaten | none | staff-only | Menu item only shown to root. |
| "Dossierbronnen" (source + status; ONS report-PDF adapter, expertisegroep) | Integratie > Dossierbronnen | none | medium | New 2026-08-26; ONS report PDFs 2026-09-15 and 2026-11-06. |
| "ORU-koppeling" (status, "ORU schema genereren", max answer age) | Integratie > ORU-koppeling | partly: `admin/settings.mdx` | medium | Moved out of Instellingen (2026-08-28). Create/delete endpoint is root-only. |
| "IP-filter EPD en Admin" | Integratie > IP-filter EPD en Admin | none | medium | Easy to lock yourself out; deserves a warning page. |
| "Admin-gebruikers" | Gebruikers > Admin-gebruikers | partly: `admin/users.mdx` | medium | Rights list is outdated; "assign only rights you hold" (2026-05-06); MFA removal by account managers (2026-10-02). |
| "EPD-gebruikers" | Gebruikers > EPD-gebruikers | partly: `admin/users.mdx` | medium | Rights list outdated; filter "Alleen gebruikers met rechten" (2026-09-07). |
| "Instellingen" (Algemeen: naam; Actieve functies; Toegestane inlogmethoden) | Organisatie > Instellingen | partly: `admin/settings.mdx` | medium | Most described settings no longer exist (see below). |
| "Contactgegevens" (contacts for outages, security incidents, privacy, patient questions; "bevestigen") | Organisatie > Contactgegevens | none | high | Major release note 2026-10-08. Admins must confirm it regularly. |
| "E-mail" (afzendernaam, afzenderadres, reply-to, footer, "Link in uitnodigingen") | Organisatie > E-mail | none | medium | "Link in uitnodigingen" needs a redirect on the customer's website (2026-09-24). |
| "Clientportaal" ("Alle medewerkers kunnen respondenten een account laten aanmaken voor de clientportal") | Organisatie > Clientportaal | partly: `epd/client-portal-login.mdx` | low | One checkbox. |
| "Organisatie archiveren" | Organisatie > Organisatie archiveren | none | low | |
| "Wachtwoord veranderen" | User menu (top right) | none | low | |
| "MFA configureren" | User menu | covered: `admin/index.mdx` | | |
| "Telefoonnummer" | User menu | none | medium | New 2026-11-25. RoQua calls this number before resetting MFA. |
| NL/EN switch, "Uitloggen" | User menu | none | low | |
| "RoQua Platformtools" (Vragenlijst-release notes, Labwaarden, Aankondigingen, Release notes edit, Report template snippets, global Verwijderverzoeken, Management Info, global Admin-gebruikers, Audit Logs, Console-sessies, Delayed Job, Good Job) | Orange bar at bottom of sidebar | none | staff-only | Root only. Keep out of user docs. |
| "Organisaties" list / new organization | `/admin/organizations` | none | staff-only | Root only. |

## Respondent side

| Screen / feature (NL label) | Where in the app | Docs | Priority | Note |
|---|---|---|---|---|
| Login via link in invitation (e-mail, SMS, letter) | `fill_out/session/login` | none | high | Error texts (link expired, incomplete, "twee keer geopend" by virus scanners) are undocumented; clinicians are the ones a respondent asks when they see one. |
| Login with "Persoonlijke code" | `/login`, `/client/login` | none | high | Includes temporary block after too many wrong codes ("Neem contact op met uw behandelaar"). |
| Progress page ("Voortgang invullen vragenlijsten", "Invullen onderbreken", resume later) | Fill-out flow | none | medium | |
| "Controlevraag" (questionnaire expired while filling out) | Fill-out flow | none | low | |
| Password prompt when resuming a partly filled-out questionnaire | Fill-out flow (`responses#edit`) | none | low | |
| Done page ("Download antwoorden" PDF, "invulsessie afsluiten", return URL) | End of fill-out flow | none | low | |
| "Op eigen initiatief in te vullen" block | Fill-out flow | covered: `features/self-initiables.mdx` | | |
| Questionnaire language choice | Fill-out flow (`settings/preferred_languages`) | none | low | Language used is now stored (2026-09-29). |
| "Uitschrijven" (unsubscribe link in invitations) | `client/unsubscribe/:payload` | none | medium | Afmeldlink variable for research orgs (2026-10-22). |
| Client portal account creation, 2FA setup, recovery codes, password reset | `client/welcome`, Rodauth pages | partly: `epd/client-portal-login.mdx` | medium | Described from the clinician's side only. |
| Portal home "Vragenlijsten die je nu kunt invullen" | Client portal | partly: `epd/client-portal-login.mdx` | low | |
| "Recente uitkomsten" / "Uitkomsten: Vragenlijsten" (50 per page) | Client portal | partly: `epd/client-portal-login.mdx` | low | Paging added 2026-10-06. |
| "Jouw rapporten" | Client portal | partly: `epd/client-portal-login.mdx` | medium | Visibility is set in "Rapporten (nieuw)" step 3. Clinicians need to know what the patient sees. |
| "Lopende protocollen" / "Stop dit protocol" / "Deelname beheren" | Client portal | none | medium | Patients can stop an auto protocol themselves. Clinicians should know. |
| Self-registration ("Aanmelden", "Opnieuw inloggen na registratie", login by e-mail) | `registration/$slug/register`, `client/login_by_email` | none | medium | Configured via "Aanmeldpagina's". |
| SSO login for respondents | `client/sso` (SSO token with `sso_client` right) | none | low | |
| PETRA diary app | Separate app (`frontend/apps/petra`) | none | low | May need its own docs if PETRA gets a module page. |
| DigiCGT app | Separate app (`frontend/apps/digicgt`) | none | low | Project-specific. |

## Release notes not reflected in the docs

- `2024-03-11-kenmerken-export-en-protocollen-menu.md`: custom "kenmerk" on protocols, measurements and notification templates → `admin/rom_config/protocols.mdx`
- `2024-10-31-nieuwe-layout-en-protocolbescherming.md`: new layout for klaarzetten/invullen → screenshots in `epd/measure/measurements/*`
- `2025-02-06-verbergen-metingen-petra-app.md`: questionnaires are hidden, not deleted, when removed from a meting → `admin/rom_config/protocols.mdx`
- `2025-02-25-taal-wisselen-protocollen-filteren.md`: language switch in the EPD menu; protocol filter in Admin → new short section in an EPD page; `admin/rom_config/protocols.mdx`
- `2025-03-24-nieuwe-timeline-en-vragenlijstengine.md`: SQLite export gets its own menu item; "Aangevraagde Exportbestanden" page → `admin/data_exports.mdx` or new page
- `2025-04-03-opties-zelf-invulbare-vragenlijsten.md`: self-initiable reminders, personalisation, end time → `features/self-initiables.mdx`
- `2025-04-29-zoekfunctie-non-response-dossiergegevens.md`: viewing/editing non-response moved to the new app → `epd/measure/measurements/non-respons.mdx`
- `2025-05-07-patient-eerst-openstaande-vragenlijsten.md`: patient shown first among pending questionnaires → `epd/overview/index.mdx`
- `2025-06-04-infoblok-en-bulkacties.md`: regular admin users can run bulk actions → new page for bulk actions
- `2025-07-30-nieuwe-metingen-indeling-verbeteringen.md`: e-mail to clinician when a questionnaire is completed; notification template per auto protocol; "always all free questionnaires" on a meting → `epd/first_use.mdx` (preferences), `admin/rom_config/protocols.mdx`
- `2026-01-29-verwijderverzoeken-protocollen-samenvoegen.md`: "Verwijderingsverzoeken" overview → new page
- `2026-02-25-protocollen-sorteren-epd-pagina.md`: "Overzicht van alle vragenlijsten" new page in EPD; sort protocols alphabetically → new EPD section; `admin/rom_config/protocols.mdx`
- `2026-03-09-roqua-admin-redesign-eerste-paginas.md`: Admin redesign → all admin screenshots
- `2026-05-06-notificatietemplates-en-rechten.md`: template editor with SMS preview and history; assign only rights you hold → `admin/rom_config/invitation_templates.mdx`, `admin/users.mdx`
- `2026-07-12-voornaamwoorden-instelbaar-patienten.md`: pronouns per patient → `epd/client-data.mdx`
- `2026-08-18-niet-bezorgde-notificatie-zichtbaar.md` and `2026-08-18-verzendpogingen-notificaties.md`: delivery status on notifications → `epd/measure/notifications.mdx`
- `2026-08-21-direct_response_in_past.md`: no future date for paper entry → `epd/measure/measurements/direct-invullen.mdx`
- `2026-08-25-nieuwe-indeling-admin-navigatie.md`: new admin sidebar groups (Dossiers, ROM-config, Data, Integratie, Gebruikers, Organisatie) → docs sidebar structure under `admin/` (the "Overig" group no longer exists)
- `2026-08-26-dossierbronnen-admin.md`: "Dossierbronnen" → new page under `admin/integration/`
- `2026-08-28-oru-koppeling-pagina.md`: ORU settings moved to "ORU-koppeling" → move section out of `admin/settings.mdx` into a new integration page
- `2026-09-07-professional-rights-explicit.md`: "Alle rechten" for EPD users removed → `admin/users.mdx`
- `2026-09-07-professionals-rights-filter.md`: filter EPD users on rights → `admin/users.mdx`
- `2026-09-08-bulkacties-resultaat.md`, `2026-09-15-bulk-uitnodigen-meting-en-template-kiezen.md`, `2026-10-28-bulkacties-voor-andere-respondenten.md`: bulk actions → new page
- `2026-09-14-testdossiers-in-data-export.md` (major): test dossiers excluded from exports by default → `admin/data_exports.mdx`
- `2026-09-15-ons-report-pdf-poc.md`, `2026-11-06-ons-archive-deleted-reports.md`, `2026-11-06-ons-expertisegroep.md`: report PDFs to ONS → Dossierbronnen page; mention in `epd/reports.mdx`
- `2026-09-17-rapport-aanmaken-nieuwe-versie.md` (major): "Rapporten (nieuw)" → `epd/reports.mdx` (rewrite) or new page
- `2026-09-17-recht-clientportal-account-uitnodigen.md`: per-user right and renamed org setting → `admin/users.mdx`, `epd/client-portal-login.mdx`
- `2026-09-24-link-in-uitnodigingen-via-eigen-website.md`, `2026-09-28-inlogadres-in-uitnodigingen.md`: "Link in uitnodigingen" and `{{login_url}}` → new "E-mail" settings page; `admin/rom_config/invitation_templates.mdx`
- `2026-10-02-mfa-verwijderen-met-accountbeheer.md`: MFA removal by account managers → `admin/users.mdx`
- `2026-10-05-organisatienaam-wijzigen.md`: organization name in Instellingen → `admin/settings.mdx`
- `2026-10-06-radargrafiek-alle-invullingen.md`: radar chart shows older fill-outs → `epd/outcome.mdx`
- `2026-10-06-uitkomsten-per-pagina.md`: client portal outcomes paged → respondent-side page (new)
- `2026-10-08-contactgegevens.md` (major): "Contactgegevens" → new page
- `2026-10-08-nieuwe-pagina-automatisch-protocol.md`: new auto protocol detail page with timeline → `epd/measure/automatic_protocols.mdx`
- `2026-10-08-protocol-inactief-maken-foutmelding.md`: message when deactivating a protocol in use → `admin/rom_config/protocols.mdx`
- `2026-10-15-afwijkende-geboortedatum-instellen.md`: deviating birth date → `epd/client-data.mdx`
- `2026-10-15-petra-stemmingsvragen-kiezen.md`, `2026-10-28-petra-eindtijd-aanpasbaar.md`, `2026-12-01-petra-rapport-nieuwe-pagina.md`: PETRA diary composition and reports → new page
- `2026-10-22-afmeldlink-onderzoeksorganisaties.md`: afmeldlink variable → `admin/rom_config/invitation_templates.mdx`
- `2026-10-23-volgorde-acties-na-invullen.md`: "Acties na invullen" ordering → new page or section in `admin/rom_config/protocols.mdx`
- `2026-11-09-reset_mfa.md`: reset respondent authenticator/password → `epd/client-portal-login.mdx`
- `2026-11-15-dossierimport-robuuster.md`: Excel CSV import → `admin/dossiers.mdx`
- `2026-11-16-actieve-abonnementen-automatische-protocollen.md`: active subscription count → new admin auto-protocol page
- `2026-11-18-sociale-netwerken.md`: "Sociale netwerken" → new page
- `2026-11-23-meetmomenten-vast-schema.md`: "Meetmomenten" for fixed-schedule auto protocols → `epd/measure/automatic_protocols.mdx`
- `2026-11-24-vragenlijsten-altijd-einddatum.md`: every questionnaire has an end date → `epd/measure/measurements/klaarzetten.mdx`, `admin/settings.mdx` ("Vervalperiode")
- `2026-11-25-statistieken-vernieuwd.md`: new "Statistieken" page → new page; fix `admin/overview.mdx`
- `2026-11-25-telefoonnummer-account.md`: phone number on admin account → `admin/index.mdx`

## Documented but gone

- `admin/settings.mdx`: describes a setting for the manual link, a setting to ask clinicians for personal data on first use, an ORU export-format setting and "Cache-tijd NAW". None are on `app/views/admin/organizations/settings/show.html.haml`. Current settings are name, "Selecteren van vragenlijst mag alleen als er een afdeling is geselecteerd", "Invulperiode", "Vervalperiode", "Bewaartermijn NAW", "Actieve laboratoria", "Toegestane inlogmethoden". ORU moved to "ORU-koppeling" (`oru_endpoints_controller.rb`, release note 2026-08-28).
- `admin/users.mdx`: EPD right "Alle rechten" no longer exists (`Professional::RIGHTS` = update_response_values, destroy_responses, testing_tools, invite_respondents_to_create_accounts; release note 2026-09-07). Admin right "Gebruikersrechten toekennen + alle andere rechten" is now two rights: "Admingebruikers" and "Alle rechten (ook nieuwe rechten in de toekomst)" (`config/locales/models/rights.nl.yml`). The list also misses "Gegevensverwijderverzoeken", "Responses importeren" and "EPD-gebruikers".
- `epd/reports.mdx`: "gedownload als Word-bestand". Reports download as PDF only (`Epd::ReportsController#pdf`; release note 2026-09-17). "De knop Rapporten bovenaan de timeline" is now Menu > Analyse > Rapporten.
- `admin/rom_config/report_templates.mdx`: "Voorbeeld Downloaden om de Word-versie van het rapport te bekijken". No download route for report templates (`config/routes.rb`: only edit_mode, form_data, print, preview). "Voorbeeld downloaden" exists only for notification templates.
- `admin/overview.mdx`: "statistieken over je RoQua dataset". The Overzicht page now only shows announcements (`dashboard/show.html.haml`). Statistics live under "Statistieken".
- `admin/other/release_notes.mdx`: "Onder Overig → Release notes". The sidebar has no Overig group; Release notes is a top-level item (`_admin_redesign_sidebar.html.haml`). The 2026-07-27 note's "Extra → Release notes" is also outdated.
- `admin/other/medo_migratie.mdx`, section "Hoe werkt de migratie?": "voorbeeldmodus" and the "Migreer dit project" button. No such UI in `app/views/admin`; `MedoConversion` is kept "as historical record". Webhooks to Medoq were removed (2026-09-11, internal). The "Waar vind ik wat?" part is still useful.
- `epd/first_use.mdx`: forced personal-data prompt with "Medewerker Updaten" and the preferences icon "linksonder". The string "Medewerker Updaten" is not in the app; preferences are under Menu > "Mijn gegevens en instellingen". The afdeling dropdown "boven in de RoQua interface" only appears on legacy pages when `deprecated_team_selector_visible` is on.
- `admin/rom_config/protocols.mdx`: "Met de pijltjes … de volgorde veranderen". Ordering is drag-and-drop (`reorder` endpoints, sortable tables).
