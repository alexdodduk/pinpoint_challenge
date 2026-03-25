require "test_helper"

class TranscriptAnalysisJobTest < ActiveJob::TestCase
  GITHUB_MODELS_URL = "https://models.inference.ai.azure.com/chat/completions"

  setup do
    @transcript = transcripts(:first)
  end

  test "calls analyse on transcript and broadcasts result" do
    response_body = JSON.generate({
      choices: [{
        message: {
          content: JSON.generate({ mentions: [] })
        }
      }]
    })

    stub_request(:post, GITHUB_MODELS_URL).to_return(
      status: 200,
      body: response_body,
      headers: { "Content-Type" => "application/json" }
    )

    assert_nothing_raised do
      TranscriptAnalysisJob.perform_now(@transcript.id)
    end
  end
end
