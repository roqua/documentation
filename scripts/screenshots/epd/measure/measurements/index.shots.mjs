// Screenshots for src/content/docs/docs/epd/measure/measurements/index.mdx.
// Data comes from index.setup.rb.

export default async function ({ page, data, epdLogin, shot }) {
  await epdLogin(data.epd_login_url);

  // The client tab: "Laatst ingevuld" with "Recentelijk" and a date, one list
  // preselected, and all four buttons.
  await page.goto(data.choose_url);
  await page.getByRole("cell", { name: "Recentelijk" }).waitFor();
  await shot("epd/measure-measurement", [
    page.getByRole("link", { name: "Medewerker" }),
    page.getByRole("button", { name: "Klaarzetten…" }),
  ]);

  // The "Invullen…" form for two medewerker lists. The link only gets its button
  // role once a list is selected.
  await page.getByRole("link", { name: "Medewerker" }).click();
  for (const name of data.professional_lists) {
    await page.getByRole("row", { name: new RegExp(name) }).getByRole("checkbox").check();
  }
  await page.getByRole("button", { name: "Invullen…" }).click();
  await page.getByText("Afnamedatum:").waitFor();
  await shot("epd/measure-professional", [
    page.getByText("Vragenlijsten", { exact: true }),
    page.getByRole("button", { name: "Invullen", exact: true }),
  ]);
}
