require "test_helper"

class CandidatesControllerTest < ActionDispatch::IntegrationTest
  def candidate
    candidates(:alice)
  end

  test "should get index" do
    get candidates_url
    assert_response :success
  end

  test "should get new" do
    get new_candidate_url
    assert_response :success
  end

  test "should create candidate" do
    assert_difference("Candidate.count") do
      post candidates_url, params: { candidate: { name: "Bob Jones", email: "bob@example.com" } }
    end
    assert_redirected_to candidate_url(Candidate.last)
  end

  test "should not create candidate with invalid params" do
    assert_no_difference("Candidate.count") do
      post candidates_url, params: { candidate: { name: "", email: "" } }
    end
    assert_response :unprocessable_entity
  end

  test "should show candidate" do
    get candidate_url(candidate)
    assert_response :success
  end

  test "should get edit" do
    get edit_candidate_url(candidate)
    assert_response :success
  end

  test "should update candidate" do
    patch candidate_url(candidate), params: { candidate: { name: "Alice Updated", email: "alice.updated@example.com" } }
    assert_redirected_to candidate_url(candidate)
  end

  test "should not update candidate with invalid params" do
    patch candidate_url(candidate), params: { candidate: { name: "", email: "" } }
    assert_response :unprocessable_entity
  end

  test "should destroy candidate" do
    deletable = Candidate.create!(name: "Temp Candidate", email: "temp@example.com")
    assert_difference("Candidate.count", -1) do
      delete candidate_url(deletable)
    end
    assert_redirected_to candidates_url
  end
end
