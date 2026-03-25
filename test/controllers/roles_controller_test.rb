require "test_helper"

class RolesControllerTest < ActionDispatch::IntegrationTest
  def role
    roles(:engineering_role)
  end

  test "should get index" do
    get roles_url
    assert_response :success
  end

  test "should get new" do
    get new_role_url
    assert_response :success
  end

  test "should create role" do
    assert_difference("Role.count") do
      post roles_url, params: { role: { name: "Frontend Engineer", location: "Remote", department: "Product" } }
    end
    assert_redirected_to role_url(Role.last)
  end

  test "should not create role with invalid params" do
    assert_no_difference("Role.count") do
      post roles_url, params: { role: { name: "", location: "", department: "" } }
    end
    assert_response :unprocessable_entity
  end

  test "should show role" do
    get role_url(role)
    assert_response :success
  end

  test "should get edit" do
    get edit_role_url(role)
    assert_response :success
  end

  test "should update role" do
    patch role_url(role), params: { role: { name: "Lead Engineer", location: "Remote", department: "Engineering" } }
    assert_redirected_to role_url(role)
  end

  test "should not update role with invalid params" do
    patch role_url(role), params: { role: { name: "", location: "", department: "" } }
    assert_response :unprocessable_entity
  end

  test "should destroy role" do
    assert_difference("Role.count", -1) do
      delete role_url(role)
    end
    assert_redirected_to roles_url
  end
end
