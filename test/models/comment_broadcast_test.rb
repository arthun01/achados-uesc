require "test_helper"

class CommentBroadcastTest < ActiveSupport::TestCase
  include ActiveJob::TestHelper

  test "broadcasting a comment on create" do
    publication = publications(:one)
    comment = publication.comments.build(
      content: "Test broadcast",
      session_hash: "123",
      author_name: "Test"
    )

    assert_enqueued_jobs 1 do
      comment.save!
    end
  end
end
