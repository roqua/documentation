// Screenshots for src/content/docs/docs/epd/measure/measurements/direct-invullen.mdx.
// Data comes from direct-invullen.setup.rb.

export default async function ({ page, data, epdLogin, shot }) {
  await epdLogin(data.epd_login_url);

  // The form, with "Overnemen van papier" chosen so the date field is visible too.
  await page.goto(data.choose_url);
  await page.getByRole("row", { name: /OQ-45/ }).getByRole("checkbox").check();
  await page.getByRole("button", { name: "Direct invullen" }).click();
  await page.getByRole("radio", { name: /^Overnemen van papier/ }).check();
  const startButton = page.getByRole("button", { name: "Invullen" });
  await shot("epd/measure-direct-invullen", [page.getByText("Vragenlijsten", { exact: true }), startButton]);

  // A paper form with unanswered questions: "Klaar" turns into "Toch opslaan".
  await startButton.click();
  await page.getByRole("button", { name: "Klaar" }).click();
  const warning = page.getByText("Deze vragenlijst is nog niet volledig ingevuld!");
  await shot("epd/measure-direct-invullen-toch-opslaan", [
    warning.locator(".."),
    page.getByRole("button", { name: "Toch opslaan" }),
  ]);
}
