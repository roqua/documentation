# Dossiers omnummeren

Page: `src/content/docs/docs/admin/other/dossier_epd_id_changes.mdx`
Status: update
Reader: A functional admin who must fix a patient number after the EPD renumbered a client or after a client ended up with two dossiers in RoQua.

## Purpose
Renumbering and merging are irreversible and change what the data export and the EPD see. The page should explain when to renumber vs merge, what happens to responses, respondents and auto protocols, what the export looks like afterwards, and what blocks a merge. The base is right, but the merge flow now has a respondent-matching step, the menu location moved, and the consequences are not described.

## Findings

### F1. Menu location and title
Type: structure
The page sits under "Overig" in the docs; in the app it is "Dossiers → Dossiers omnummeren/samenvoegen" (`app/views/layouts/_admin_redesign_sidebar.html.haml:35`). The list page title is "Dossiernummerwijzigingen", the button "Dossier omnummeren of samenvoegen met ander dossier" (`config/locales/admin_area/dossier_epd_id_changes.nl.yml`). Move the page to the Dossiers group and use the menu label as title. It can also be reached from a dossier's edit form via "Aanpassen" next to the patient number (`app/views/admin/organizations/dossiers/edit.html.haml:9`).

### F2. Flow is now two steps with a respondent-matching table
Type: outdated
Step 1: enter "Vervallen" and "Nieuw". Step 2 depends on whether the new number exists (`dossier_epd_id_changes/_confirm_rename.html.haml`, `_match_respondents_page.html.haml`):
- New number unknown: blue notice "Er bestaat geen dossier met het nieuwe id. Dus dit wordt een simpele omnummering."
- New number exists: warning "Let op: er bestaat reeds een dossier met het nieuwe nummer.", checkbox "Ja, ik wil deze twee dossiers samenvoegen", and a table "Respondent in te vervallen dossier" / "Samenvoegen met" / "Label in doeldossier" where you choose per respondent (parent, teacher, etc.) which respondent in the target dossier it merges into, or "Nieuwe respondent".
The page's "gele blok verschijnt na de eerste klik" description is outdated, and the matching step is the part admins need help with. Validation messages to document: duplicate target, duplicate label (`config/locales/models/dossier_epd_id_change.nl.yml`).

### F3. Merge blocked by running auto protocols
Type: gap
"Dossiers kunnen niet worden samengevoegd wanneer ze beiden op een lopend abonnement hebben op hetzelfde automatische protocol." (`dossier_epd_id_change.nl.yml` `cannot_merge_dossiers_with_protocol_subscriptions`). Tell admins to deactivate one subscription first.

### F4. Consequences for data are not described
Type: why
After a change, all responses are under the new number, so the CSV `patient_id` column shows the new number for historical rows too (export uses the dossier's current number, `app/models/data_export/response_details.rb:7`). Researchers who linked on the old number need to know. Also: the EPD can trigger the same change via SSO with `previous_clientid` (`app/controllers/epd/sessions_controller.rb:79-82`), which is why the "Aanvrager" column can show an EPD user instead of an admin email (`index.html.haml` requester column). Merges cannot be undone (`warning_will_merge_dossiers`).

### F5. Required right
Type: gap
Needs the right "Dossiers omnummeren/samenvoegen" (`dossier_epd_id_changes_controller.rb:26-28`).

### F6. Language
Type: language
"clientnummer" vs "cliëntnummer" in the same paragraph. "Admin" vs "Beheermodule". Title "Dossiers omnummeren" omits "samenvoegen", the more dangerous half.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/admin_dossier_epd_id_changes_index.png` | Old navbar, button and history table (Datum/Tijd, Vervallen, Nieuw, Aanvrager) | outdated: layout; columns still match | `spec/features/screenshots/admin_merge_dossiers_spec.rb` |
| `/screenshots/admin_dossier_epd_id_changes_merge_confirmation.png` | Old merge confirmation with checkbox, no respondent table | outdated: respondent-matching table added; layout | `spec/features/screenshots/admin_merge_dossiers_spec.rb` |
