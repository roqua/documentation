# Helpers for screenshot setup scripts. These run inside the roqua dev app via
# `bin/rails runner`, so all roqua models are available.
module ScreenshotSetup
  ROM_HOST = ENV.fetch("ROQUA_DEV_HOST", "rom.roqua.eu")
  SSO_CONSUMER_KEY = "docs_screenshots"
  PROFESSIONAL_EPD_ID = "docs_behandelaar"

  module_function

  # A dossier owned by one screenshot script, emptied on every run so reruns give the
  # same screens. The client is fictional, so nothing personal ends up in an image.
  def reset_dossier(organization, epd_id:)
    dossier = organization.dossiers.load_by_epd_id!(epd_id)
    dossier.responses.destroy_all
    FillOutRequest.where(dossier:).destroy_all

    dossier.patient_respondent.update!(
      firstname: "Sanne", lastname: "Voorbeeld",
      gender: "2", birthdate: Date.civil(1990, 3, 14),
      email: "sanne.voorbeeld@example.com"
    )
    dossier.reload
  end

  # A response that counts as filled out at +completed_at+. The answers are empty:
  # enough for screens that only show that and when a questionnaire was filled out.
  def completed_response(dossier, questionnaire, completed_at:, respondent: dossier.patient_respondent)
    fill_out_request = FillOutRequest.create!(dossier:, respondent_type: respondent.respondent_type)
    response = Responses::Create.run!(questionnaire:, dossier:, fill_out_request:, respondent:,
                                      flags: {}, textvars: {}, open_from: completed_at - 10.minutes)
    response.update_columns(completed_at:, created_at: completed_at - 10.minutes)
    response
  end

  # A signed URL that logs the docs professional into the EPD module for +dossier+,
  # the same way a real EPD launches RoQua.
  def epd_login_url(organization, dossier)
    sso_token = organization.sso_tokens.find_or_create_by!(consumer_key: SSO_CONSUMER_KEY) do |token|
      token.rights = ["sso_epd"]
    end
    professional = organization.professionals.load_by_epd_id!(PROFESSIONAL_EPD_ID)
    professional.update!(firstname: "Robin", lastname: "Behandelaar", email: "behandelaar@example.com")

    params = AuthenticatorRepository.get(:epd, organization, sso_token.consumer_key)
                                    .generate_backdoor(consumer_key: sso_token.consumer_key,
                                                       userid: PROFESSIONAL_EPD_ID, clientid: dossier.epd_id)
    "https://#{organization.key}.#{ROM_HOST}/session/create_from_epd?#{params.to_query}"
  end

  # A page in the React EPD frontend (epd.roqua.eu in dev).
  def epd_app_url(organization, dossier, path)
    "#{EpdNextRoutes.base_uri}/#{organization.key}/#{dossier.id}/#{path}"
  end

  # The capture script reads the last line starting with this marker.
  def output(data)
    puts "SCREENSHOT_DATA=#{data.to_json}"
  end
end
