require "test_helper"

class PublicationCleanupJobTest < ActiveJob::TestCase
  test "archives publications older than 15 days instead of destroying" do
    old_publication = publications(:one)
    old_publication.update!(created_at: 16.days.ago)

    recent_publication = publications(:two)

    assert_changes -> { old_publication.reload.archived? }, from: false, to: true do
      PublicationCleanupJob.perform_now
    end

    assert Publication.exists?(old_publication.id)
    assert Publication.exists?(recent_publication.id)
  end
end
