module Transcript::Analysable
  extend ActiveSupport::Concern

  MODEL = "gpt-4o"
  GITHUB_MODELS_URL = "https://models.inference.ai.azure.com/chat/completions"

  def analyse
    skills = interview.role.skills.to_a

    if skills.empty?
      return { success: false, error: "No skills defined for this role." }
    end

    if body.blank?
      return { success: false, error: "Transcript body is blank." }
    end

    response = openai_client.chat(
      parameters: {
        model: MODEL,
        response_format: { type: "json_object" },
        messages: [
          { role: "system", content: system_prompt },
          { role: "user",   content: user_message(skills) }
        ]
      }
    )

    raw    = response.dig("choices", 0, "message", "content")
    parsed = JSON.parse(raw)
    items  = parsed.is_a?(Array) ? parsed : parsed.values.first

    ActiveRecord::Base.transaction do
      mentions.destroy_all
      items.each { |item| build_mention(item, skills) }
    end

    { success: true, count: items.size }
  rescue ::JSON::ParserError => e
    { success: false, error: "Could not parse LLM response: #{e.message}" }
  rescue ::OpenAI::Error, ::Faraday::Error => e
    { success: false, error: "API error: #{e.message}" }
  end

  private

  def openai_client
    ::OpenAI::Client.new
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

  def user_message(skills)
    skill_list = skills.map { |s| "- #{s.description}" }.join("\n")

    <<~MSG
      Skills:
      #{skill_list}

      Transcript:
      #{body}
    MSG
  end

  def build_mention(item, skills)
    skill = skills.find { |s| s.description == item["skill"] }
    return unless skill
    return unless %w[positive negative].include?(item["sentiment"])

    mentions.create!(
      skill:     skill,
      sentiment: item["sentiment"],
      excerpt:   item["excerpt"].to_s.strip,
      reasoning: item["reasoning"].to_s.strip
    )
  end
end
