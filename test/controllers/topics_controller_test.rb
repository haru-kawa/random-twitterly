require "test_helper"

class TopicsControllerTest < ActionDispatch::IntegrationTest
  test "should get home" do
    get topics_home_url
    assert_response :success
  end

  test "should get posts" do
    get topics_posts_url
    assert_response :success
  end

  test "should get shuffle" do
    get topics_shuffle_url
    assert_response :success
  end
end
