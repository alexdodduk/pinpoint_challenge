require "test_helper"

class TranscriptAnalysisServiceTest < ActiveSupport::TestCase
  GITHUB_MODELS_URL = "https://models.inference.ai.azure.com/chat/completions"

  setup do
    @transcript = transcripts(:first)
    @skill      = skills(:delivery)
  end

  test "returns failure when role has no skills" do
    role = Role.create!(name: "Empty Role", location: "Remote", department: "Test")
    interview = Interview.create!(date: Date.today, role: role, candidate: candidates(:alice))
    transcript = Transcript.create!(body: "Some text", interview: interview)

    result = TranscriptAnalysisService.new(transcript).call
    assert_equal false, result[:success]
    assert_match "No skills defined", result[:error]
  end

  test "returns failure when transcript body is blank" do
    @transcript.update_column(:body, "")
    result = TranscriptAnalysisService.new(@transcript).call
    assert_equal false, result[:success]
    assert_match "blank", result[:error]
  end

  test "creates mentions from a successful API response" do
    response_body = JSON.generate({
      choices: [{
        message: {
          content: JSON.generate({
            mentions: [{
              skill:     @skill.description,
              sentiment: "positive",
              excerpt:   "I owned the full delivery",
              reasoning: "Candidate described end-to-end ownership."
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

    result = TranscriptAnalysisService.new(@transcript).call

    assert result[:success]
    assert_equal 1, result[:count]

    mention = @transcript.mentions.reload.last
    assert_equal "positive", mention.sentiment
    assert_equal "I owned the full delivery", mention.excerpt
  end

  test "replaces existing mentions on re-run" do
    @transcript.mentions.create!(
      skill: @skill, sentiment: "negative",
      excerpt: "old", reasoning: "old reasoning"
    )

    response_body = JSON.generate({
      choices: [{
        message: {
          content: JSON.generate({
            mentions: [{
              skill:     @skill.description,
              sentiment: "positive",
              excerpt:   "new excerpt",
              reasoning: "new reasoning"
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

    result = TranscriptAnalysisService.new(@transcript).call
    assert result[:success]
    assert_equal 1, @transcript.mentions.reload.count
    assert_equal "positive", @transcript.mentions.first.sentiment
  end

  test "returns failure on JSON parse error" do
    stub_request(:post, GITHUB_MODELS_URL).to_return(
      status: 200,
      body: JSON.generate({ choices: [{ message: { content: "not valid json {{" } }] }),
      headers: { "Content-Type" => "application/json" }
    )

    result = TranscriptAnalysisService.new(@transcript).call
    assert_equal false, result[:success]
    assert_match "Could not parse", result[:error]
  end

  test "returns failure on API error" do
    stub_request(:post, GITHUB_MODELS_URL).to_return(status: 401, body: "Unauthorized")

    result = TranscriptAnalysisService.new(@transcript).call
    assert_equal false, result[:success]
    assert_match "API error", result[:error]
  end
end
