OpenAI.configure do |config|
  config.access_token = Rails.application.credentials.github_token
  config.uri_base     = "https://models.inference.ai.azure.com"
  config.api_version  = ""
end
