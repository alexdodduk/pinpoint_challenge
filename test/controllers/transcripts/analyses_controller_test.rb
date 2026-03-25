require "test_helper"

class Transcripts::AnalysesControllerTest < ActionDispatch::IntegrationTest
  GITHUB_MODELS_URL = "https://models.inference.ai.azure.com/chat/completions"

  setup do
    @transcript = transcripts(:first)
    @interview  = @transcript.interview
    @role       = @interview.role
  end

  test "create redirects with notice on success" do
    response_body = JSON.generate({
      choices: [{
        message: {
          content: JSON.generate({
            mentions: [{
              skill:     skills(:delivery).description,
              sentiment: "positive",
              excerpt:   "I led the delivery",
              reasoning: "Clear ownership demonstrated."
            }]
          })
        }
      }]
    })

    stub_request(:post, GITHUB_MODELS_URL).to_return(
      status: 200,
      body: response_body,
      headers: { "Content-Type" => "application/json" }
    )

    post transcript_analysis_path(@transcript)

    assert_redirected_to role_interview_path(@role, @interview)
    assert_match "Analysis complete", flash[:notice]
  end

  test "create redirects with alert on API failure" do
    stub_request(:post, GITHUB_MODELS_URL).to_return(status: 401, body: "Unauthorized")

    post transcript_analysis_path(@transcript)

    assert_redirected_to role_interview_path(@role, @interview)
    assert_match "Analysis failed", flash[:alert]
  end
end
