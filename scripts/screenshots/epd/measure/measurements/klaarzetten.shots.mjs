// Screenshots for src/content/docs/docs/epd/measure/measurements/klaarzetten.mdx.
// Data comes from klaarzetten.setup.rb.

export default async function ({ page, data, epdLogin, shot, highlight }) {
  await epdLogin(data.epd_login_url);

  // Choosing questionnaires, with the button that leads to this page.
  await page.goto(data.choose_url);
  const prepareButton = page.getByRole("button", { name: "Klaarzetten…" });
  await page.getByRole("cell", { name: "Recentelijk" }).waitFor();
  const unhighlight = await highlight(prepareButton);
  await shot("epd/measure-klaarzetten-kiezen", [page.getByRole("link", { name: "Patiënt" }), prepareButton]);
  await unhighlight();

  // The form, with e-mail chosen so the invitation and reminder options are visible.
  // The e-mail preview below them is left out to keep the image a readable size.
  await prepareButton.click();
  await page.getByRole("radio", { name: "Via email versturen zodra invulbaar" }).check();
  await shot("epd/measure-klaarzetten", [
    page.getByText("Vragenlijsten", { exact: true }),
    page.getByRole("spinbutton", { name: "Stuur reminder na:" }),
  ]);
}
