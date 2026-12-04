# Screenshot scripts

Screenshots for the user docs are made by scripts, so they can be made again when the
app changes. Each docs page with screenshots gets two files here, at the same path as
the page under `src/content/docs/docs/`:

- `<page>.setup.rb` puts the roqua dev database in the right state. It runs inside the
  roqua app via `bin/rails runner`, starts from the demo org seed, and resets the
  records it owns on every run. It ends with `ScreenshotSetup.output(...)`, which hands
  URLs and ids to the capture script. Helpers are in `setup_helpers.rb`.
- `<page>.shots.mjs` drives Chrome with Playwright and writes the PNGs into
  `public/screenshots/`. Helpers are in `shots.mjs`:
  - `shot(name, locators)` crops to the smallest rectangle around the given elements,
    plus some padding.
  - `highlight(locator)` draws a red outline around an element until you undo it.
  - `epdLogin(url)` logs in to the EPD module with the signed URL from the setup.

Find elements by what the user sees (`getByRole("button", { name: "Klaarzetten…" })`),
not by CSS classes. When a label changes in the app, the script fails, and that tells
you the page text needs checking too.

## Running

You need the roqua dev server running (`bin/dev`, reachable at rom.roqua.eu and
epd.roqua.eu) and Google Chrome installed.

```
node scripts/screenshots/run.mjs epd/measure/measurements/klaarzetten
```

The setup changes your roqua dev database, so `rails db:reset` when you want a clean one.
By default the runner looks for roqua next to this repo and runs Ruby through
`mise exec`. Override that with `ROQUA_DIR` and `ROQUA_RAILS_RUNNER`.

Dates in the images follow the day you run the script. That is fine: one script makes
all of a page's images in one go, so they agree with each other.
