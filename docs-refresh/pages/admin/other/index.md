# Overig

Page: `src/content/docs/docs/admin/other/index.mdx`
Status: rewrite
Reader: Nobody in particular; it is a sidebar group container.

## Purpose
This group has no counterpart in the app anymore. It should be dissolved and its pages moved to the groups the app uses.

## Findings

### F1. Empty page for a group that no longer exists
Type: structure
The file has only frontmatter. The app sidebar has no "Overig" group since the regrouping of 2026-08-25 (`app/views/layouts/_admin_redesign_sidebar.html.haml`, `doc/release_notes/2026-08-25-nieuwe-indeling-admin-navigatie.md`). Move "Dossiers omnummeren" to the Dossiers group, "Release notes" to top level next to Overzicht/Statistieken, and remove the Medo page (see its findings). Then delete this index.

### F2. Inbound links will break
Type: structure
`beleid/releasebeleid.md` links to `/docs/admin/other/release_notes/`. Update or add a redirect when moving.

## Screenshots

None
