class PublicationCleanupJob < ApplicationJob
  queue_as :default

  def perform
    Publication.active.where("created_at < ?", 15.days.ago).find_each do |publication|
      publication.image.purge if publication.image.attached?
      publication.update(archived: true)

      # Remove from the real-time feed if someone is looking
      publication.broadcast_remove_to "publications"
    end
  end
end
