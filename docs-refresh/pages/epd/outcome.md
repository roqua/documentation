# Uitkomsten

Page: `src/content/docs/docs/epd/outcome.mdx`
Status: rewrite
Reader: A behandelaar who wants to read a client's scores, risks and answers over time, for example before a session or an evaluation.

## Purpose
The page should help the reader interpret what is on the screen:
- what the risk and attention labels mean;
- which norm group a score was computed against;
- why some scores are missing;
- how to read change over time in the charts;
- when to use Uitkomsten (look now) and when to use Rapporten (keep a document).

It currently only lists tabs and tips. Some of those tips describe UI that no longer exists.

## Findings

### F1. Navigation via the removed icon sidebar
Type: outdated
Line 10 says to click the `outcome_icon` icon. The left icon bar is gone. The page is now reached via the "Menu" button, then "Uitkomsten" under the "Analyse" group (`roqua/app/models/organization_navbar.rb:65-71`, `roqua/config/locales/common/navbar.nl.yml` `navitem.outcome`, `roqua/app/views/layouts/_navbar.html.haml`). Replace the icon with that menu path.

### F2. "Download" link on charts
Type: outdated
Line 33 refers to a "Download" link at the top right of a chart. Charts now have the Highcharts menu button, which offers PNG, JPEG, PDF and SVG (`roqua/app/javascript/components/Highcharts/BaseChart.ts:132-139`). Describe that button instead.

### F3. Clinical change icons
Type: outdated
Lines 20-21 explain the `pos_change` and `neg_change` icons. Only CSS for them still exists (`roqua/app/assets/stylesheets/epd_area/outcomes.sass:10-18`). I found no view that renders the `.change` classes. Clinical change now shows in the Grafieken tab: point at a score to see the lines "Grens betrouwbare verbetering" and "Grens betrouwbare verslechtering" (`roqua/app/views/epd/outcomes/graphs.html.haml:21-23`, `outcome.nl.yml` `crit_change_*`), and in the OQ-45 tooltip (`OQ45Tooltip.tsx`). Check on one questionnaire before you remove the icon tips.

### F4. "Rode/gele gradiënt" no longer describes the UI
Type: outdated
Lines 18-19 talk about red and yellow gradients. The current UI uses:
- labels "RISICO'S" and "AANDACHTSPUNTEN" per meetmoment (`roqua/app/views/epd/outcomes/_response_header.html.haml:12-17`);
- a badge "AANDACHT" or "RISICO" next to the questionnaire in the sidebar (`_questionnaires.html.haml:12-19`);
- tinted, bold answer rows in Antwoorden (`outcomes.sass:91-95`).

Describe those, and say what an organisation's risk rules mean in practice. For example, a risk label on a suicidality item should be checked in the Antwoorden tab.

### F5. Tabs and controls not mentioned
Type: gap
The page does not mention these parts of the screen:
- The "Overzicht" tab. It appears only for questionnaires that define an overview, and it is then the default tab (`roqua/app/use_cases/outcome_tabs.rb:3-7`).
- The "Uitleg" tab, which appears when the questionnaire has an outcome description.
- The "Toon/verberg alle antwoordopties en hun waardes" toggle, the icon next to print. It is remembered per user (`_navbar.html.haml:37-55`).
- The sidebar checkbox "Nieuwste invullingen eerst", also remembered per user (`_sidebar_controls.html.haml`), and the "Selecteer een protocol" filter, shown when there are several protocols.
- The "Antwoorden aanpassen" button per meetmoment, shown when the user may edit answers (`_response_header.html.haml:23-28`).
- Paging: Schalen shows 10 measurements per page and Antwoorden shows one.

### F6. No explanation of how to read the scores
Type: why
The page should explain:
- The line "Interpretatie: geslacht … geboortejaar" shows which demographics, and so which norm group, were used when this response was scored (`roqua/app/decorators/response_decorator.rb:74-80`). Changing the demographics later does not rescore old responses (`frontend/apps/epd/src/locales/nl/RespondentEditor.json` `demographicsForm.description`). Link to `epd/client-data`.
- "Er werden onvoldoende vragen beantwoord om een score te kunnen berekenen" means too many answers are missing. "Deze score bestond nog niet toen de vragenlijst werd ingevuld" means the score was added to the questionnaire later (`outcome.nl.yml`, `roqua/doc/release_notes/2026-11-21-scores-oude-metingen.md`).
- Charts are split per respondent type, so a parent's list and the client's list appear as separate charts (`graphs.html.haml:24-29`).
- Variants of a questionnaire are combined under one name (`roqua/app/controllers/epd/outcomes_controller.rb:76`).

### F7. Responses with hidden values
Type: why
Overzicht and Grafieken leave out responses marked `hide_values_from_professionals`. Schalen and Antwoorden do not apply that filter (`outcomes_controller.rb:79-80`). Check how those two tabs show such responses, then add a line, because a medewerker will see different counts on different tabs.

### F8. Repeated tips in raw HTML
Type: structure
The print tip appears three times. Each tip block is a hand-written `<ul>` inside `:::tip`. Use one short "Afdrukken" line and plain Markdown lists. Add one sentence on how this screen differs from Rapporten: Uitkomsten is for looking now, a rapport is a stored document. Link to `epd/reports`.

### F9. Language
Type: language
Line 10 uses the English word "outcome" in quotes twice. The UI says "Uitkomsten". "Schalen", "Grafieken" and "Antwoorden" match the tab labels (`outcome.nl.yml`). The paging buttons read "« Later" and "Eerder »" (`roqua/config/locales/common/pagination.nl.yml:5-6`), so the text on line 44 is fine.

## Screenshots

| Image | Shows | Verdict | Generator spec |
| --- | --- | --- | --- |
| `/screenshots/outcome2.png` | Schalen tab for OQ-45 with the old dark icon sidebar and old header | outdated: the frame is now a top navbar with "Nieuwe meting" and "Menu" (`layouts/_navbar.html.haml`); the sidebar lacks the "Nieuwste invullingen eerst" checkbox (added 2023). The tab bar and table still match. | `spec/features/screenshots/epd_spec.rb` (scenario 'outcome', `outcome2`) |
| `/screenshots/outcome3.png` | Grafieken tab with the expanded old icon sidebar ("Auto-Protocollen", "Uitnodigings Brieven") | outdated: old frame and menu labels; the current label is "Uitnodigingsbrieven" (`navbar.nl.yml`). The chart area is plausible. | `spec/features/screenshots/epd_spec.rb` (`outcome3`) |
| `/screenshots/outcome4.png` | Antwoorden tab with « Later / Eerder » paging | outdated: old frame; content matches `answers.html.haml` and `pagination.nl.yml` | `spec/features/screenshots/epd_spec.rb` (`outcome4`) |
