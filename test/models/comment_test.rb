require "test_helper"

class CommentTest < ActiveSupport::TestCase
  setup do
    @publication = publications(:one)
  end

  test "should be valid with content, session_hash and publication" do
    comment = Comment.new(content: "Test message", session_hash: "123", publication: @publication)
    assert comment.valid?
    assert_not_nil comment.author_name
  end

  test "should not be valid without content" do
    comment = Comment.new(session_hash: "123", publication: @publication)
    assert_not comment.valid?
  end

  test "should not be valid with content exceeding 280 characters" do
    comment = Comment.new(content: "a" * 281, session_hash: "123", publication: @publication)
    assert_not comment.valid?
  end

  test "deterministic name generation based on session_hash and publication_id" do
    comment1 = Comment.new(content: "A", session_hash: "abc", publication: @publication)
    comment1.valid? # triggers before_validation

    comment2 = Comment.new(content: "B", session_hash: "abc", publication: @publication)
    comment2.valid?

    assert_equal comment1.author_name, comment2.author_name

    # Different publication, same session
    other_publication = publications(:two)
    comment3 = Comment.new(content: "C", session_hash: "abc", publication: other_publication)
    comment3.valid?

    assert_not_equal comment1.author_name, comment3.author_name

    # Different session, same publication
    comment4 = Comment.new(content: "D", session_hash: "def", publication: @publication)
    comment4.valid?

    assert_not_equal comment1.author_name, comment4.author_name
  end
end
