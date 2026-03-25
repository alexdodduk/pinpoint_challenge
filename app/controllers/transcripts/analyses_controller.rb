module Transcripts
  class AnalysesController < ApplicationController
    before_action :set_transcript

    def create
      TranscriptAnalysisJob.perform_later(@transcript.id)
      respond_to do |format|
        format.turbo_stream
      end
    end

    private
      def set_transcript
        @transcript = Transcript.find(params[:transcript_id])
      end
  end
end
