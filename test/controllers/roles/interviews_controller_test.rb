require "test_helper"

class Roles::InterviewsControllerTest < ActionDispatch::IntegrationTest
  def role
    roles(:engineering_role)
  end

  def interview
    interviews(:first)
  end

  def candidate
    candidates(:alice)
  end

  test "should get index" do
    get role_interviews_url(role)
    assert_response :success
  end

  test "should get new" do
    get new_role_interview_url(role)
    assert_response :success
  end

  test "should create interview" do
    assert_difference("Interview.count") do
      post role_interviews_url(role), params: {
        interview: {
          date: "2024-06-01",
          candidate_id: candidate.id,
          transcript_attributes: { body: "Went well overall." }
        }
      }
    end
    assert_redirected_to role_interview_url(role, Interview.last)
  end

  test "should not create interview with invalid params" do
    assert_no_difference("Interview.count") do
      post role_interviews_url(role), params: {
        interview: { date: "", candidate_id: "" }
      }
    end
    assert_response :unprocessable_entity
  end

  test "should show interview" do
    get role_interview_url(role, interview)
    assert_response :success
  end

  test "should get edit" do
    get edit_role_interview_url(role, interview)
    assert_response :success
  end

  test "should update interview" do
    patch role_interview_url(role, interview), params: {
      interview: {
        date: "2024-07-01",
        candidate_id: candidate.id,
        transcript_attributes: { id: interview.transcript.id, body: "Updated transcript body." }
      }
    }
    assert_redirected_to role_interview_url(role, interview)
  end

  test "should not update interview with invalid params" do
    patch role_interview_url(role, interview), params: {
      interview: { date: "", candidate_id: "" }
    }
    assert_response :unprocessable_entity
  end

  test "should destroy interview" do
    assert_difference("Interview.count", -1) do
      delete role_interview_url(role, interview)
    end
    assert_redirected_to role_url(role)
  end
end
