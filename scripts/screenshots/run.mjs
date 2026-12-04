// Regenerates the screenshots for one docs page.
//
//   node scripts/screenshots/run.mjs epd/measure/measurements/klaarzetten
//
// 1. Runs <page>.setup.rb inside the roqua dev app (bin/rails runner) to put the
//    database in the right state. Its last SCREENSHOT_DATA= line is JSON for step 2.
// 2. Runs <page>.shots.mjs with Playwright against the running dev server, writing
//    PNGs into public/screenshots/.
//
// Needs the roqua dev server running (rom.roqua.eu / epd.roqua.eu) and Google Chrome.
// ROQUA_DIR defaults to a roqua checkout next to this repo.

import { execSync } from "node:child_process";
import { existsSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { chromium } from "playwright";
import { createShooter } from "./shots.mjs";

const here = path.dirname(fileURLToPath(import.meta.url));
const repoRoot = path.resolve(here, "../..");
const roquaDir = process.env.ROQUA_DIR ?? path.resolve(repoRoot, "../roqua");
const railsRunner = process.env.ROQUA_RAILS_RUNNER ?? "mise exec -- bin/rails runner";

const docsPage = process.argv[2];
if (!docsPage) {
  console.error("Usage: node scripts/screenshots/run.mjs <docs page, e.g. epd/measure/measurements/klaarzetten>");
  process.exit(1);
}

const setupFile = path.join(here, `${docsPage}.setup.rb`);
const shotsFile = path.join(here, `${docsPage}.shots.mjs`);
for (const file of [setupFile, shotsFile]) {
  if (!existsSync(file)) throw new Error(`Missing ${path.relative(repoRoot, file)}`);
}

console.log(`Setting up data (${path.relative(repoRoot, setupFile)})`);
const setupOutput = execSync(`${railsRunner} ${JSON.stringify(setupFile)}`, {
  cwd: roquaDir,
  encoding: "utf8",
  stdio: ["ignore", "pipe", "inherit"],
});
const dataLine = setupOutput.split("\n").findLast((line) => line.startsWith("SCREENSHOT_DATA="));
if (!dataLine) throw new Error(`Setup printed no SCREENSHOT_DATA line:\n${setupOutput}`);
const data = JSON.parse(dataLine.slice("SCREENSHOT_DATA=".length));

const browser = await chromium.launch({ channel: "chrome" });
try {
  const context = await browser.newContext({
    viewport: { width: 1280, height: 900 },
    deviceScaleFactor: 2,
    locale: "nl-NL",
    timezoneId: "Europe/Amsterdam",
  });
  const page = await context.newPage();
  const { default: takeShots } = await import(shotsFile);
  await takeShots({ page, data, ...createShooter(page, path.join(repoRoot, "public/screenshots")) });
} finally {
  await browser.close();
}
