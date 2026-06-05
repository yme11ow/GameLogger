require "test_helper"

class SyncsControllerTest < ActionDispatch::IntegrationTest
  test "should get steam" do
    get syncs_steam_url
    assert_response :success
  end
end
