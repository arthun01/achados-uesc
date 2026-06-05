require "test_helper"

class CommentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @publication = publications(:one)
    @original_cache_store = ActionController::Base.cache_store
    ActionController::Base.cache_store = ActiveSupport::Cache::MemoryStore.new
  end

  teardown do
    ActionController::Base.cache_store = @original_cache_store
  end

  test "should create comment and save session_hash" do
    assert_difference("Comment.count") do
      post publication_comments_url(@publication), params: { comment: { content: "Test comment" } }
    end

    assert_response :success
    assert_not_nil Comment.last.session_hash
  end

  test "should rate limit comment creation" do
    # 5 allowed
    5.times do
      post publication_comments_url(@publication), params: { comment: { content: "Test comment" } }
      assert_response :success
    end

    # 6th should fail with 429
    post publication_comments_url(@publication), params: { comment: { content: "Test comment 6" } }
    assert_response :too_many_requests
  end

  test "should destroy comment with correct session" do
    post publication_comments_url(@publication), params: { comment: { content: "Test comment" } }
    comment = Comment.last

    assert_difference("Comment.count", -1) do
      delete publication_comment_url(@publication, comment)
    end
    assert_response :success
  end

  test "should not destroy comment with incorrect session" do
    # User 1 creates comment
    post publication_comments_url(@publication), params: { comment: { content: "Test comment" } }
    comment = Comment.last

    # User 2 tries to delete
    reset!
    
    assert_no_difference("Comment.count") do
      delete publication_comment_url(@publication, comment)
    end
    assert_response :forbidden
  end
end
