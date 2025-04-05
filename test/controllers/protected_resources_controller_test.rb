require "test_helper"

class ProtectedResourcesControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get protected_resources_show_url
    assert_response :success
  end
end
