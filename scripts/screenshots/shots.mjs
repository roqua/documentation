// Helpers handed to every <page>.shots.mjs script.

import { mkdirSync } from "node:fs";
import path from "node:path";

// Dev-only UI that must never end up in a docs image.
const HIDE_DEV_UI = `
  footer.TanStackRouterDevtools { display: none !important; }
  a > .bg-error { display: none !important; } /* "DEVELOPMENT" badge */
`;

export function createShooter(page, outputDir) {
  // Logs in to the EPD module with the signed URL from ScreenshotSetup.epd_login_url.
  async function epdLogin(url) {
    await page.goto(url);
    await page.waitForURL(/epd\.roqua\.eu/);
  }

  // Screenshot of the smallest rectangle around all +locators+, plus +padding+ CSS px.
  // Cropping by element means the script never has to know pixel positions.
  async function shot(name, locators, { padding = 16 } = {}) {
    // boundingBox() is relative to the viewport, and scrolling to the next element
    // moves it, so convert each box to page coordinates right after measuring it.
    const boxes = [];
    for (const locator of [locators].flat()) {
      await locator.scrollIntoViewIfNeeded();
      const box = await locator.boundingBox();
      if (!box) throw new Error(`${name}: ${locator} is not visible`);
      const scrollY = await page.evaluate(() => window.scrollY);
      boxes.push({ ...box, y: box.y + scrollY });
    }
    // A full-page shot lets the clip extend beyond the viewport.
    const top = Math.min(...boxes.map((b) => b.y)) - padding;
    const left = Math.min(...boxes.map((b) => b.x)) - padding;
    const bottom = Math.max(...boxes.map((b) => b.y + b.height)) + padding;
    const right = Math.max(...boxes.map((b) => b.x + b.width)) + padding;

    const file = path.join(outputDir, `${name}.png`);
    mkdirSync(path.dirname(file), { recursive: true });
    // A sticky header is drawn wherever the page is scrolled to, which would put it
    // in the middle of a full-page shot. At the top it stays outside the clip.
    await page.evaluate(() => window.scrollTo(0, 0));
    await page.screenshot({
      path: file,
      fullPage: true,
      clip: { x: Math.max(0, left), y: Math.max(0, top), width: right - Math.max(0, left), height: bottom - Math.max(0, top) },
      animations: "disabled",
      caret: "hide",
      style: HIDE_DEV_UI,
    });
    console.log(`  ${path.relative(process.cwd(), file)}`);
  }

  // Draws an outline around +locator+ until the returned function is called.
  async function highlight(locator) {
    await locator.evaluate((el) => {
      el.dataset.docsHighlight = el.getAttribute("style") ?? "";
      el.style.outline = "3px solid #e5484d";
      el.style.outlineOffset = "3px";
    });
    return () =>
      locator.evaluate((el) => {
        el.setAttribute("style", el.dataset.docsHighlight);
        delete el.dataset.docsHighlight;
      });
  }

  return { epdLogin, shot, highlight };
}
