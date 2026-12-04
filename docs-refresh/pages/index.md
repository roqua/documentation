# Handleiding

Page: `src/content/docs/docs/index.mdx`
Status: update
Reader: Anyone who opens the user manual and needs to know where to look: by feature, by screen, or for a term.

## Purpose
The page routes readers to the feature pages, the module manuals and the glossary. It does that, but it only covers the two staff-facing modules. It has no route for "what does the client or respondent see".

## Findings

### F1. No route for the respondent side
Type: gap
The page lists only the EPD module and the admin module. The respondent side has no section of its own: the fill-out screens and the cliëntportaal (`roqua/frontend/apps/client/src/routes/portal/index.tsx`) are only described in passing on `epd/client-portal-login.mdx` and `features/self-initiables.mdx`. Add a third bullet, for example "Wat ziet de respondent?". Point it at the feature pages for now, and at a cliëntportaal page once one exists.

### F2. Routing duplicated on features/index
Type: structure
`features/index.mdx` has a "Waar begin je?" section with the same two choices ("functie" or "scherm") as "Op functie" and "Op module" here. Keep the routing on this page and cut the copy on the features index, or the other way round.

### F3. Language
Type: language
The page mixes "je" (lines 11-19) and "u" (line 31: "Komt u een term tegen die bij u op de werkvloer anders heet?"). Use "je". Line 32 promises the glossary explains "respons". `roqua/CONTEXT.md` (Response) says to use "ingevulde vragenlijst" or "invulling" with external parties. Change both pages together.

## Screenshots

None
