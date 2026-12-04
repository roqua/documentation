// Screenshots for src/content/docs/docs/epd/measure/automatic_protocols.mdx.
// Data comes from automatic_protocols.setup.rb.

export default async function ({ page, data, epdLogin, shot, highlight }) {
  await epdLogin(data.start_login_url);

  // Where to start one: an expanded protocol on "Nieuwe meting".
  await page.goto(data.measure_url);
  const lastAutoProtocol = page.getByRole("link", { name: "Demo: Random Scheduler" });
  await page.getByText(data.protocol_name, { exact: true }).first().click();
  await lastAutoProtocol.waitFor();
  await page.mouse.move(0, 0); // the header stays grey while hovered
  // The innermost element holding both the card's subtitle and its items is the card.
  const card = page
    .locator("div")
    .filter({ hasText: "auto-protocollen en" })
    .filter({ has: lastAutoProtocol })
    .last();
  const unhighlight = await highlight(page.getByRole("link", { name: data.auto_protocol_name, exact: true }));
  await shot("epd/measure-autoprotocol", card);
  await unhighlight();

  // The start form is an older page that scrolls inside its own container, so a full
  // page shot only sees the viewport. A tall, narrower viewport fits the whole form.
  await page.setViewportSize({ width: 1000, height: 2200 });
  await page.goto(data.start_form_url);
  const sections = page.locator(".protocol-subscription-form .section-container");
  await sections.first().waitFor();
  await shot("epd/measure-automatic-protocols-starten", [
    sections.first(),
    sections.last(),
    page.getByRole("button", { name: "Start automatisch protocol" }),
  ]);
  await page.setViewportSize({ width: 1280, height: 900 });

  // A running protocol, as listed on the dossier overview.
  await epdLogin(data.running_login_url);
  await page.goto(data.overview_url);
  const settings = page.getByText("Instellingen", { exact: true });
  await settings.waitFor();
  await shot("epd/measure-automatic-protocols-overzicht", [
    page.getByText("Actieve automatische protocollen", { exact: true }),
    settings,
    page.getByText("Einddatum", { exact: true }),
  ]);

  // The new version of the page behind "Instellingen", with its timeline.
  await page.goto(data.subscription_url);
  await page.getByText("ingevuld", { exact: true }).waitFor();
  await shot("epd/measure-automatic-protocols-lopend", [
    page.getByRole("banner").filter({ hasText: data.auto_protocol_name }),
    page.getByRole("button", { name: "Stoppen..." }),
    page.getByText(/^Automatisch protocol aangemaakt/),
  ]);
}
