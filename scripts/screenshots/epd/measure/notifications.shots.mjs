// Screenshots for src/content/docs/docs/epd/measure/notifications.mdx.
// Data comes from notifications.setup.rb.

export default async function ({ page, data, epdLogin, shot }) {
  await epdLogin(data.epd_login_url);

  // Step 1: the client has lists pending, the father has none.
  await page.goto(data.new_url);
  await page.getByText("2 in te vullen vragenlijsten").waitFor();
  const step1 = page.getByRole("heading", { name: "Kies ontvanger van de uitnodiging" });
  const step3 = page.getByRole("heading", { name: /^Voorbeeld & versturen/ });
  await shot("epd/notifications-create1", [step1, step3]);

  // Step 2: the template list, cropped below the first few groups.
  await page.getByRole("button", { name: "Kies", exact: true }).first().click();
  await page.getByRole("cell", { name: "Algemene templates" }).waitFor();
  await shot("epd/notifications-create2", [
    page.getByRole("heading", { name: "Kies template voor uitnodiging" }),
    page.getByRole("row", { name: "Voor Digicgt event-based protocol Kies" }),
  ]);

  // Step 3: preview and the "Aanmaken" button.
  await page
    .getByRole("row", { name: "Algemene RoQua uitnodiging Kies" })
    .getByRole("button", { name: "Kies", exact: true })
    .click();
  const create = page.getByRole("button", { name: "Aanmaken" });
  await page.getByRole("link", { name: "klik hier" }).waitFor();
  await shot("epd/notifications-create3", [step3, create]);

  // The invitation page of an invitation whose last e-mail bounced. Only the status and
  // e-mail blocks: on a wide screen they are a narrow column that would be blown up in
  // the docs, so use a width at which the page stacks them at full width.
  await page.setViewportSize({ width: 760, height: 900 });
  await page.goto(data.show_url);
  await page.getByText("Laatste poging niet bezorgd").waitFor();
  await page.getByRole("link", { name: "klik hier" }).waitFor();
  // The dev server can't reach the mail provider, so it says it couldn't check the
  // address. Production shows nothing there when all is well.
  const devOnly = page.getByText("We konden niet opvragen of van dit e-mailadres");
  await devOnly.waitFor();
  await devOnly.evaluate((el) => (el.style.display = "none"));
  const container = "xpath=ancestor::div[contains(concat(' ', @class, ' '), ' space-y-2 ')][1]";
  await shot("epd/notifications-show", [
    page.getByText("Laatste poging niet bezorgd").locator(container),
    page.getByRole("button", { name: "Verstuur e-mail" }).locator(container),
  ]);
}
