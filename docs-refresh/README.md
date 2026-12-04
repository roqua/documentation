# Docs refresh

Working folder for bringing the Dutch user manual (`src/content/docs/docs/`) back in line
with the app. It is not part of the site. When the work is done, this folder is empty and
gets deleted.

## The problem

1. Most screenshots no longer match the app. Both the EPD module and the Beheermodule got
   new navigation, and many screens were rebuilt, in 2025–2026.
2. The pages describe *how* (click this, then that) but rarely *why*: what a feature is for,
   when to use it, what happens as a consequence for the respondent and the data, and
   what the pitfalls are.
3. Parts of the app have no documentation at all, and some documented screens no longer
   exist.

## Scope

- The Dutch pages are the authority. English translations (`src/content/docs/en/`) are
  out of scope for now and will follow the Dutch pages later.
- Technical docs (`technical/`) and policy (`beleid/`) are out of scope.

## What's in here

| File | What it holds |
| --- | --- |
| `pages/**` | One findings file per doc page. The path mirrors `src/content/docs/docs/`, e.g. `pages/epd/outcome.md` is about `epd/outcome.mdx`. |
| `themes.md` | Issues that cut across pages, and the decisions they need. |
| `screenshots.md` | Every image, its verdict (outdated/ok), and whether a spec in `roqua` can regenerate it. Also the unused images. |
| `gaps.md` | App screens and recent release notes that the docs don't cover, with priorities. |

Each findings file says who reads the page, what the page should help them decide, and
then lists findings `F1`, `F2`, … with a type:

- `screenshot`: image outdated, missing or misleading
- `outdated`: text no longer matches the app
- `why`: explains the clicks, not the purpose, consequences or pitfalls
- `gap`: something on this screen the page doesn't cover
- `structure`: belongs elsewhere, should be split or merged, stub, broken link
- `language`: typos, tone, terminology

A page's `Status` is `rewrite` (doesn't serve its reader; restructure) or `update`
(sound base; specific fixes).

## How to work with it

- Refer to findings by file and number: `epd/outcome F3`, `themes T2`.
- A fix branch changes the doc page **and** removes the findings it fixed, in the same PR.
  A finding that turns out to be wrong is removed too, with a line in the PR description
  saying why. When a findings file has no findings left, delete it.
- Findings were written from reading the `roqua` code (references like
  `app/views/...:12` are paths in that repo, as of `6d956423ed`, 2026-12-02), not from
  clicking through the running app. Check behaviour in the app before you document it.
  Where an auditor was unsure, the finding says so.
- Keep branches small: one page, or one theme. Do the open decisions in `themes.md` first;
  they affect every page.

## Starting point (2026-12-04)

This is a snapshot. It is not kept up to date.

- 42 pages audited: 19 need a rewrite and 23 an update. None were fine as they are.
- 83 image references: 53 outdated, 27 ok, 3 unclear. 37 more images in
  `public/screenshots/` are not used by any page.
- `gaps.md` lists about 45 release notes since 2024 that the docs don't reflect, and
  43 screens or flows with no page at all: 21 in the Beheermodule, 13 on the respondent
  side, 9 in the EPD module.
