// Screenshots for src/content/docs/docs/epd/measure/index.mdx.
// Data comes from index.setup.rb.

export default async function ({ page, data, epdLogin, shot }) {
  await epdLogin(data.epd_login_url);

  // A protocol card has no role or label of its own; it is the nearest card around its name.
  const card = (name) =>
    page.getByText(name, { exact: true }).first().locator("xpath=ancestor::div[contains(@class, 'overflow-hidden')][1]");

  // The page as it opens: filters, search, "Sorteer op", the starred protocol at the top
  // and opened, and the next protocol closed.
  await page.goto(data.measure_url);
  await page.getByRole("link", { name: /^Evaluatie/ }).waitFor();
  await shot("epd/measure-page", [page.getByText("Start nieuwe meting", { exact: true }), card("Auto ROM")]);

  // "depressie" matches a protocol name, an automatic protocol and a questionnaire, so
  // one card shows all three kinds of match, including the "Bevat:" line.
  await page.getByRole("searchbox").fill("depressie");
  await page.getByRole("button", { name: "Zoek" }).click();
  await page.getByText(/voldoen aan je zoekopdracht/).waitFor();
  // The filters sit 8px above the search box, so a smaller padding keeps them out.
  await shot("epd/measure-zoeken", [page.getByRole("searchbox"), card("Winterdepressie")], { padding: 6 });
}
