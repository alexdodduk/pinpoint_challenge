class TranscriptAnalysisJob < ApplicationJob
  queue_as :default

  def perform(transcript_id)
    transcript = Transcript.find(transcript_id)
    transcript.analyse
    Turbo::StreamsChannel.broadcast_replace_to(
      transcript,
      target: "mentions_#{transcript.id}",
      partial: "roles/interviews/mentions",
      locals: { transcript: transcript }
    )
  end
end
