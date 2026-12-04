# Screenshots

See `themes.md` T1 for the pipeline problem and decision D1.

When a branch replaces an image, update its row here. When the page stops using an
image, delete the image and its row.

Summary at the start (2026-12-04): 83 references, 53 outdated, 27 ok, 3 unclear.
Most images marked "ok" were made by hand in 2025. They still match the screen, but
nothing will tell us when they stop matching.

## Referenced images

Aggregated from the Screenshots tables in `pages/`. The page file has the evidence for each verdict.
"done" means the image is made by a script in `scripts/screenshots/`. The Generator column
otherwise names an old spec in `roqua`, which we no longer use (see `themes.md` D1).

| Image | Page | Verdict | Generator |
| --- | --- | --- | --- |
| `/screenshots/dataexport.png` | [admin/data_exports.md](pages/admin/data_exports.md) | outdated | `spec/features/screenshots/admin_spec.rb` |
| `gegevens-wijzigen.png` (relative) | [admin/dossiers.md](pages/admin/dossiers.md) | outdated | none |
| `ongekoppelde-dossiers.png` (relative) | [admin/dossiers.md](pages/admin/dossiers.md) | outdated | none |
| `/screenshots/admin_api_tokens_created.png` | [admin/integration/api_tokens.md](pages/admin/integration/api_tokens.md) | outdated | `spec/features/screenshots/admin_api_tokens_spec.rb` |
| `/screenshots/admin_api_tokens_index.png` | [admin/integration/api_tokens.md](pages/admin/integration/api_tokens.md) | outdated | `spec/features/screenshots/admin_api_tokens_spec.rb` |
| `/screenshots/admin_api_tokens_new.png` | [admin/integration/api_tokens.md](pages/admin/integration/api_tokens.md) | outdated | `spec/features/screenshots/admin_api_tokens_spec.rb` |
| `/screenshots/admin_api_tokens_revoked.png` | [admin/integration/api_tokens.md](pages/admin/integration/api_tokens.md) | outdated | `spec/features/screenshots/admin_api_tokens_spec.rb` |
| `/screenshots/admin_sso_tokens_created.png` | [admin/integration/sso_tokens.md](pages/admin/integration/sso_tokens.md) | outdated | `spec/features/screenshots/admin_sso_tokens_spec.rb` |
| `/screenshots/admin_sso_tokens_index.png` | [admin/integration/sso_tokens.md](pages/admin/integration/sso_tokens.md) | outdated | `spec/features/screenshots/admin_sso_tokens_spec.rb` |
| `/screenshots/admin_sso_tokens_new.png` | [admin/integration/sso_tokens.md](pages/admin/integration/sso_tokens.md) | outdated | `spec/features/screenshots/admin_sso_tokens_spec.rb` |
| `/screenshots/admin_sso_tokens_revoked.png` | [admin/integration/sso_tokens.md](pages/admin/integration/sso_tokens.md) | outdated | `spec/features/screenshots/admin_sso_tokens_spec.rb` |
| `/screenshots/admin_dossier_epd_id_changes_index.png` | [admin/other/dossier_epd_id_changes.md](pages/admin/other/dossier_epd_id_changes.md) | outdated | `spec/features/screenshots/admin_merge_dossiers_spec.rb` |
| `/screenshots/admin_dossier_epd_id_changes_merge_confirmation.png` | [admin/other/dossier_epd_id_changes.md](pages/admin/other/dossier_epd_id_changes.md) | outdated | `spec/features/screenshots/admin_merge_dossiers_spec.rb` |
| `/screenshots/medo-migration/dossier-table-two-types-of-ids.png` | [admin/other/medo_migratie.md](pages/admin/other/medo_migratie.md) | outdated | none |
| `/screenshots/admin_release_notes_index.png` | [admin/other/release_notes.md](pages/admin/other/release_notes.md) | outdated | none |
| `/screenshots/admin_release_notes_recipients.png` | [admin/other/release_notes.md](pages/admin/other/release_notes.md) | outdated | none |
| `/screenshots/overzicht.png` | [admin/overview.md](pages/admin/overview.md) | outdated | `spec/features/screenshots/admin_spec.rb` (scenario 'dashboard' still visits the dashboard; must be changed to visit the statistics page) |
| `/screenshots/admin_team_index.png` | [admin/rom_config/departments.md](pages/admin/rom_config/departments.md) | outdated | none |
| `/screenshots/admin_team_invitation_template.png` | [admin/rom_config/departments.md](pages/admin/rom_config/departments.md) | outdated | none |
| `/screenshots/admin_team_new.png` | [admin/rom_config/departments.md](pages/admin/rom_config/departments.md) | outdated | none |
| `/screenshots/admin_team_protocol.png` | [admin/rom_config/departments.md](pages/admin/rom_config/departments.md) | outdated | none |
| `/screenshots/uitnodigingen.png` | [admin/rom_config/invitation_templates.md](pages/admin/rom_config/invitation_templates.md) | outdated | `spec/features/screenshots/admin_spec.rb` |
| `/screenshots/uitnodigingen2.png` | [admin/rom_config/invitation_templates.md](pages/admin/rom_config/invitation_templates.md) | outdated | `spec/features/screenshots/admin_spec.rb` (visits the edit path, which now shows the Details tab only; the spec needs a step for the Template tab) |
| `/screenshots/prefillers/edit_measured_questionnaire_button.png` | [admin/rom_config/prefillers/index.md](pages/admin/rom_config/prefillers/index.md) | outdated | none |
| `/screenshots/prefillers/fhir_prefiller_form.png` | [admin/rom_config/prefillers/index.md](pages/admin/rom_config/prefillers/index.md) | outdated | none |
| `/screenshots/prefillers/prefillers_list.png` | [admin/rom_config/prefillers/index.md](pages/admin/rom_config/prefillers/index.md) | outdated | none |
| `/screenshots/prefillers/prior_response_form.png` | [admin/rom_config/prefillers/index.md](pages/admin/rom_config/prefillers/index.md) | outdated | none |
| `/screenshots/admin_protocols_index.png` | [admin/rom_config/protocols.md](pages/admin/rom_config/protocols.md) | outdated | `spec/features/screenshots/admin_protocols_editing_spec.rb` |
| `/screenshots/admin_protocols_measurements.png` | [admin/rom_config/protocols.md](pages/admin/rom_config/protocols.md) | outdated | `spec/features/screenshots/admin_protocols_editing_spec.rb` |
| `/screenshots/admin_recently_answered_questionnaires_timespan.png` | [admin/rom_config/protocols.md](pages/admin/rom_config/protocols.md) | outdated | `spec/features/screenshots/admin_recently_answered_questionnaires_spec.rb` |
| `/screenshots/epd_recently_answered_fixed_questionnaires.png` | [admin/rom_config/protocols.md](pages/admin/rom_config/protocols.md) | outdated | `spec/features/screenshots/epd_recently_answered_questionnaires_spec.rb` |
| `/screenshots/reports_new.png` | [admin/rom_config/report_templates.md](pages/admin/rom_config/report_templates.md) | outdated | `spec/features/screenshots/admin_spec.rb` |
| `/screenshots/reports_update.png` | [admin/rom_config/report_templates.md](pages/admin/rom_config/report_templates.md) | outdated | `spec/features/screenshots/admin_spec.rb` |
| `/screenshots/reports_view.png` | [admin/rom_config/report_templates.md](pages/admin/rom_config/report_templates.md) | outdated | `spec/features/screenshots/admin_spec.rb` |
| `/screenshots/reports.png` | [admin/rom_config/report_templates.md](pages/admin/rom_config/report_templates.md) | outdated | `spec/features/screenshots/admin_spec.rb` |
| `/screenshots/instellingen.png` | [admin/settings.md](pages/admin/settings.md) | outdated | `spec/features/screenshots/admin_spec.rb` |
| `/screenshots/client_portal_manage_login_2.png` | [epd/client-portal-login.md](pages/epd/client-portal-login.md) | outdated | none |
| `/screenshots/client_portal_manage_login_3.png` | [epd/client-portal-login.md](pages/epd/client-portal-login.md) | outdated | none |
| `/screenshots/eerste_gebruik_1.png` | [epd/first_use.md](pages/epd/first_use.md) | outdated | none |
| `/screenshots/eerste_gebruik_2.png` | [epd/first_use.md](pages/epd/first_use.md) | outdated | none |
| `/screenshots/epd/measure-measurement.png` | `epd/measure/measurements/index.mdx` | done | `scripts/screenshots/epd/measure/measurements/index` |
| `/screenshots/epd/measure-nonresponse.png` | `epd/measure/measurements/non-respons.mdx` | done | `scripts/screenshots/epd/measure/measurements/non-respons` |
| `/screenshots/epd/measure-non-respons-tijdlijn.png` | `epd/measure/measurements/non-respons.mdx` | done | `scripts/screenshots/epd/measure/measurements/non-respons` |
| `/screenshots/outcome2.png` | [epd/outcome.md](pages/epd/outcome.md) | outdated | `spec/features/screenshots/epd_spec.rb` (scenario 'outcome', `outcome2`) |
| `/screenshots/outcome3.png` | [epd/outcome.md](pages/epd/outcome.md) | outdated | `spec/features/screenshots/epd_spec.rb` (`outcome3`) |
| `/screenshots/outcome4.png` | [epd/outcome.md](pages/epd/outcome.md) | outdated | `spec/features/screenshots/epd_spec.rb` (`outcome4`) |
| `/screenshots/dossier_reports0.png` | [epd/reports.md](pages/epd/reports.md) | outdated | none (scenario commented out in `spec/features/screenshots/epd_spec.rb:290-322`) |
| `/screenshots/dossier_reports1.png` | [epd/reports.md](pages/epd/reports.md) | outdated | none (commented out) |
| `/screenshots/dossier_reports2.png` | [epd/reports.md](pages/epd/reports.md) | outdated | none (commented out) |
| `/screenshots/dossier_reports3.png` | [epd/reports.md](pages/epd/reports.md) | outdated | none (commented out) |
| `/screenshots/epd/selfinit_enable.png` | [features/self-initiables.md](pages/features/self-initiables.md) | outdated | none |
| `/screenshots/medo-migration/deelnemers-medo.png` | [admin/other/medo_migratie.md](pages/admin/other/medo_migratie.md) | unclear | none |
| `/screenshots/medo-migration/export-medo.png` | [admin/other/medo_migratie.md](pages/admin/other/medo_migratie.md) | unclear | none |
| `/screenshots/medo-migration/dossier-edit-md-id.png` | [admin/other/medo_migratie.md](pages/admin/other/medo_migratie.md) | ok | none |
| `/screenshots/medo-migration/dossier-edit-onderzoeksnummer.png` | [admin/other/medo_migratie.md](pages/admin/other/medo_migratie.md) | ok | none |
| `/screenshots/epd/dossier-index.png` | [epd/client-data.md](pages/epd/client-data.md) | ok | none |
| `/screenshots/client_portal_login_1.png` | [epd/client-portal-login.md](pages/epd/client-portal-login.md) | ok | none |
| `/screenshots/client_portal_login_2.png` | [epd/client-portal-login.md](pages/epd/client-portal-login.md) | ok | none |
| `/screenshots/client_portal_login.png` | [epd/client-portal-login.md](pages/epd/client-portal-login.md) | ok | none |
| `/screenshots/client_portal_manage_dossier.png` | [epd/client-portal-login.md](pages/epd/client-portal-login.md) | ok | none |
| `/screenshots/client_portal_manage_login_1.png` | [epd/client-portal-login.md](pages/epd/client-portal-login.md) | ok | none |
| `/screenshots/client_portal_navbar.png` | [epd/client-portal-login.md](pages/epd/client-portal-login.md) | ok | none |
| `/screenshots/epd/measure-autoprotocol.png` | `epd/measure/automatic_protocols.mdx` | done | `scripts/screenshots/epd/measure/automatic_protocols` |
| `/screenshots/epd/measure-automatic-protocols-starten.png` | `epd/measure/automatic_protocols.mdx` | done | `scripts/screenshots/epd/measure/automatic_protocols` |
| `/screenshots/epd/measure-automatic-protocols-overzicht.png` | `epd/measure/automatic_protocols.mdx` | done | `scripts/screenshots/epd/measure/automatic_protocols` |
| `/screenshots/epd/measure-automatic-protocols-lopend.png` | `epd/measure/automatic_protocols.mdx` | done | `scripts/screenshots/epd/measure/automatic_protocols` |
| `/screenshots/epd/measure-page.png` | `epd/measure/index.mdx` | done | `scripts/screenshots/epd/measure/index` |
| `/screenshots/epd/measure-zoeken.png` | `epd/measure/index.mdx` | done | `scripts/screenshots/epd/measure/index` |
| `/screenshots/epd/measure-direct-invullen.png` | `epd/measure/measurements/direct-invullen.mdx` | done | `scripts/screenshots/epd/measure/measurements/direct-invullen` |
| `/screenshots/epd/measure-direct-invullen-toch-opslaan.png` | `epd/measure/measurements/direct-invullen.mdx` | done | `scripts/screenshots/epd/measure/measurements/direct-invullen` |
| `/screenshots/epd/measure-professional.png` | `epd/measure/measurements/index.mdx` | done | `scripts/screenshots/epd/measure/measurements/index` |
| `/screenshots/epd/measure-klaarzetten-kiezen.png` | `epd/measure/measurements/klaarzetten.mdx` | done | `scripts/screenshots/epd/measure/measurements/klaarzetten` |
| `/screenshots/epd/measure-klaarzetten.png` | `epd/measure/measurements/klaarzetten.mdx` | done | `scripts/screenshots/epd/measure/measurements/klaarzetten` |
| `/screenshots/epd/notifications-create1.png` | `epd/measure/notifications.mdx` | done | `scripts/screenshots/epd/measure/notifications` |
| `/screenshots/epd/notifications-create2.png` | `epd/measure/notifications.mdx` | done | `scripts/screenshots/epd/measure/notifications` |
| `/screenshots/epd/notifications-create3.png` | `epd/measure/notifications.mdx` | done | `scripts/screenshots/epd/measure/notifications` |
| `/screenshots/epd/notifications-show.png` | `epd/measure/notifications.mdx` | done | `scripts/screenshots/epd/measure/notifications` |
| `/screenshots/epd/overview_autoprotocol_section.png` | [epd/overview/index.md](pages/epd/overview/index.md) | ok | none |
| `/screenshots/epd/overview_pending_section.png` | [epd/overview/index.md](pages/epd/overview/index.md) | ok | none |
| `/screenshots/epd/overview_selfinit_section.png` | [epd/overview/index.md](pages/epd/overview/index.md) | ok | none |
| `/screenshots/epd/overview_timeline.png` | [epd/overview/index.md](pages/epd/overview/index.md) | ok | none |
| `/screenshots/epd/create-nonresponse-for-pending.png` | [epd/overview/pending-responses.md](pages/epd/overview/pending-responses.md) | ok | none |
| `/screenshots/epd/overview_pending_responses_page.png` | [epd/overview/pending-responses.md](pages/epd/overview/pending-responses.md) | ok | none |
| `/screenshots/client_selfinit_fill_out.png` | [features/self-initiables.md](pages/features/self-initiables.md) | ok (labels) | none |
| `/screenshots/epd/overview_selfinit_section.png` | [features/self-initiables.md](pages/features/self-initiables.md) | ok | none |

## Unused images

Not referenced by any page on the site (Dutch or English). Delete them, unless a rewrite wants one back; the generator specs can recreate most of them.

- `/screenshots/admin_api_tokens_revoke_button_highlighted.png`
- `/screenshots/admin_api_tokens_show.png`
- `/screenshots/admin_sso_tokens_revoke_button_highlighted.png`
- `/screenshots/admin_sso_tokens_show.png`
- `/screenshots/dossier_answers_edit1.png`
- `/screenshots/dossier_answers_edit2.png`
- `/screenshots/dossier_autoprot0.png`
- `/screenshots/dossier_autoprot1.png`
- `/screenshots/dossier_autoprot3.png`
- `/screenshots/dossier_autoprot4.png`
- `/screenshots/dossier_invite0.png`
- `/screenshots/dossier_invite1.png`
- `/screenshots/dossier_invite2.png`
- `/screenshots/dossier_invites_edit1.png`
- `/screenshots/dossier_quests0.png`
- `/screenshots/dossier_quests1.png`
- `/screenshots/dossier_quests10.png`
- `/screenshots/dossier_quests11.png`
- `/screenshots/dossier_quests12.png`
- `/screenshots/dossier_quests1a.png`
- `/screenshots/dossier_quests1b.png`
- `/screenshots/dossier_quests3.png`
- `/screenshots/dossier_quests3b.png`
- `/screenshots/dossier_quests4.png`
- `/screenshots/dossier_quests4a.png`
- `/screenshots/dossier_quests5.png`
- `/screenshots/dossier_quests6.png`
- `/screenshots/dossier_quests7.png`
- `/screenshots/dossier_quests8.png`
- `/screenshots/dossier_quests9.png`
- `/screenshots/dossier1.png`
- `/screenshots/epd_outcome_scores_with_missings.png`
- `/screenshots/epd_recently_answered_questionnaires.png`
- `/screenshots/gebruikers.png`
- `/screenshots/gebruikers2.png`
- `/screenshots/patient_settings_button.png`
- `/screenshots/test_graph.png`
