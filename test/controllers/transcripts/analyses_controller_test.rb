require "test_helper"

class Transcripts::AnalysesControllerTest < ActionDispatch::IntegrationTest
  include ActiveJob::TestHelper

  setup do
    @transcript = transcripts(:first)
    @interview  = @transcript.interview
    @role       = @interview.role
  end

  test "create enqueues analysis job and responds with turbo stream" do
    assert_enqueued_with(job: TranscriptAnalysisJob, args: [@transcript.id]) do
      post transcript_analysis_path(@transcript), headers: { "Accept" => "text/vnd.turbo-stream.html" }
    end
    assert_response :ok
  end
end
