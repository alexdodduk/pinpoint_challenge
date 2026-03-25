class TranscriptAnalysisService
  MODEL = "gpt-4o"

  def initialize(transcript)
    @transcript = transcript
    @role       = transcript.interview.role
    @skills     = @role.skills.to_a
  end

  def call
    return failure("No skills defined for this role.") if @skills.empty?
    return failure("Transcript body is blank.")        if @transcript.body.blank?

    response = client.chat(
      parameters: {
        model: MODEL,
        response_format: { type: "json_object" },
        messages: [
          { role: "system", content: system_prompt },
          { role: "user",   content: user_message }
        ]
      }
    )

    raw = response.dig("choices", 0, "message", "content")
    parsed = JSON.parse(raw)
    items = parsed.is_a?(Array) ? parsed : parsed.values.first

    ActiveRecord::Base.transaction do
      @transcript.mentions.destroy_all
      items.each { |item| create_mention(item) }
    end

    { success: true, count: items.size }
  rescue JSON::ParserError => e
    failure("Could not parse LLM response: #{e.message}")
  rescue OpenAI::Error, Faraday::Error => e
    failure("API error: #{e.message}")
  end

  private

  def client
    @client ||= OpenAI::Client.new
  end

  def system_prompt
    <<~PROMPT
      You are an expert interview analyst. Given a list of skills and an interview transcript, identify where the candidate demonstrates (or fails to demonstrate) any of the listed skills.

      Return a JSON object with a single key "mentions" containing an array. Each item in the array must have:
        "skill"     - the exact skill text from the list provided
        "sentiment" - either "positive" or "negative"
        "excerpt"   - a verbatim quote from the transcript that evidences the mention
        "reasoning" - one sentence explaining your rating

      Only include skills that are clearly evidenced in the transcript. Return {"mentions": []} if none are found.
    PROMPT
  end

  def user_message
    skill_list = @skills.map { |s| "- #{s.description}" }.join("\n")

    <<~MSG
      Skills:
      #{skill_list}

      Transcript:
      #{@transcript.body}
    MSG
  end

  def create_mention(item)
    skill = @skills.find { |s| s.description == item["skill"] }
    return unless skill
    return unless %w[positive negative].include?(item["sentiment"])

    @transcript.mentions.create!(
      skill:     skill,
      sentiment: item["sentiment"],
      excerpt:   item["excerpt"].to_s.strip,
      reasoning: item["reasoning"].to_s.strip
    )
  end

  def failure(message)
    { success: false, error: message }
  end
end
