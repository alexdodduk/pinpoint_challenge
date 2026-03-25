module Transcripts
  class AnalysesController < ApplicationController
    before_action :set_transcript

    def create
      result = TranscriptAnalysisService.new(@transcript).call

      if result[:success]
        redirect_to role_interview_path(@transcript.interview.role, @transcript.interview),
                    notice: "Analysis complete — #{result[:count]} skill mention(s) found."
      else
        redirect_to role_interview_path(@transcript.interview.role, @transcript.interview),
                    alert: "Analysis failed: #{result[:error]}"
      end
    end

    private

    def set_transcript
      @transcript = Transcript.find(params[:transcript_id])
    end
  end
end
