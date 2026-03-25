require "test_helper"

class Transcript::AnalysableTest < ActiveSupport::TestCase
  GITHUB_MODELS_URL = "https://models.inference.ai.azure.com/chat/completions"

  setup do
    @transcript = transcripts(:first)
    @skill      = skills(:delivery)
  end

  test "returns failure when role has no skills" do
    role       = Role.create!(name: "Empty Role", location: "Remote", department: "Test")
    interview  = Interview.create!(date: Date.today, role: role, candidate: candidates(:alice))
    transcript = Transcript.create!(body: "Some text", interview: interview)

    result = transcript.analyse
    assert_equal false, result[:success]
    assert_match "No skills defined", result[:error]
  end

  test "returns failure when transcript body is blank" do
    @transcript.update_column(:body, "")
    result = @transcript.analyse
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

    result = @transcript.analyse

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

    result = @transcript.analyse
    assert result[:success]
    assert_equal 1, @transcript.mentions.reload.count
    assert_equal "positive", @transcript.mentions.first.sentiment
  end

  test "sends all role skills and transcript body in the prompt" do
    stub = stub_request(:post, GITHUB_MODELS_URL)
      .with { |req|
        body     = JSON.parse(req.body)
        messages = body["messages"]
        user_msg = messages.find { |m| m["role"] == "user" }&.fetch("content", "")
        sys_msg  = messages.find { |m| m["role"] == "system" }&.fetch("content", "")

        # System prompt mentions the analyst role
        sys_msg.include?("interview analyst") &&
          # User message includes every skill description for the role
          @transcript.interview.role.skills.all? { |s| user_msg.include?(s.description) } &&
          # User message includes the transcript body
          user_msg.include?(@transcript.body)
      }
      .to_return(
        status: 200,
        body: JSON.generate({ choices: [{ message: { content: JSON.generate({ mentions: [] }) } }] }),
        headers: { "Content-Type" => "application/json" }
      )

    @transcript.analyse

    assert_requested stub
  end

  test "returns failure on JSON parse error" do
    stub_request(:post, GITHUB_MODELS_URL).to_return(
      status: 200,
      body: JSON.generate({ choices: [{ message: { content: "not valid json {{" } }] }),
      headers: { "Content-Type" => "application/json" }
    )

    result = @transcript.analyse
    assert_equal false, result[:success]
    assert_match "Could not parse", result[:error]
  end

  test "returns failure on API error" do
    stub_request(:post, GITHUB_MODELS_URL).to_return(status: 401, body: "Unauthorized")

    result = @transcript.analyse
    assert_equal false, result[:success]
    assert_match "API error", result[:error]
  end
end
