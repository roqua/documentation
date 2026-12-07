// Screenshots for src/content/docs/docs/epd/measure/measurements/non-respons.mdx.
// Data comes from non-respons.setup.rb.

export default async function ({ page, data, epdLogin, shot }) {
  await epdLogin(data.epd_login_url);

  // The form, reached the way a medewerker does: select the lists, click "Non-Respons".
  // "Andere reden" is chosen so the explanation field is enabled and filled in.
  await page.goto(data.choose_url);
  await page.getByRole("checkbox", { name: "Select all" }).check();
  await page.getByRole("button", { name: "Non-Respons" }).click();
  await page.getByRole("radio", { name: "Andere reden, namelijk:" }).check();
  await page.getByRole("textbox", { name: "Toelichting overige reden" })
    .fill("Cliënt verblijft tot na de geplande eindmeting in het buitenland.");
  // The parent of each fieldset is its white card; crop to whole cards.
  await shot("epd/measure-nonresponse", [
    page.getByText("Patiënt is niet benaderd voor de ROM meting, omdat:"),
    page.getByRole("group", { name: "Vragenlijsten" }).locator("xpath=.."),
    page.getByRole("group", { name: "Non-respons" }).locator("xpath=.."),
    page.getByRole("button", { name: "Non-respons aanmaken" }),
  ]);

  // An earlier non-response on the overview, where you open it to change or delete it.
  await page.goto(data.overview_url);
  const item = page.getByText("Non-respons geregistreerd");
  await item.waitFor();
  await shot("epd/measure-non-respons-tijdlijn", [
    page.getByText("Recente activiteiten"),
    page.getByText("Start van dit dossier binnen RoQua"),
  ]);
}
