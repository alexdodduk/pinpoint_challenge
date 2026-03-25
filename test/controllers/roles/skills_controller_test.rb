require "test_helper"

class Roles::SkillsControllerTest < ActionDispatch::IntegrationTest
  def role
    roles(:engineering_role)
  end

  def skill
    skills(:delivery)
  end

  test "should get index" do
    get role_skills_url(role)
    assert_response :success
  end

  test "should get new" do
    get new_role_skill_url(role)
    assert_response :success
  end

  test "should create skill" do
    assert_difference("Skill.count") do
      post role_skills_url(role), params: { skill: { description: "Design scalable APIs" } }
    end
    assert_redirected_to role_skills_url(role)
  end

  test "should not create skill with invalid params" do
    assert_no_difference("Skill.count") do
      post role_skills_url(role), params: { skill: { description: "" } }
    end
    assert_response :unprocessable_entity
  end

  test "should show skill" do
    get role_skill_url(role, skill)
    assert_response :success
  end

  test "should get edit" do
    get edit_role_skill_url(role, skill)
    assert_response :success
  end

  test "should update skill" do
    patch role_skill_url(role, skill), params: { skill: { description: "Updated description" } }
    assert_redirected_to role_skills_url(role)
  end

  test "should not update skill with invalid params" do
    patch role_skill_url(role, skill), params: { skill: { description: "" } }
    assert_response :unprocessable_entity
  end

  test "should destroy skill" do
    assert_difference("Skill.count", -1) do
      delete role_skill_url(role, skill)
    end
    assert_redirected_to role_skills_url(role)
  end
end
