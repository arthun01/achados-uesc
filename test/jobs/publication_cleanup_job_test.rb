require "test_helper"

class PublicationCleanupJobTest < ActiveJob::TestCase
  test "destroys publications older than 7 days" do
    old_publication = publications(:one)
    old_publication.update_column(:created_at, 8.days.ago)

    recent_publication = publications(:two)

    assert_difference("Publication.count", -1) do
      PublicationCleanupJob.perform_now
    end

    assert_not Publication.exists?(old_publication.id)
    assert Publication.exists?(recent_publication.id)
  end
end
