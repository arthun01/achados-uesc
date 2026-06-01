class PublicationCleanupJob < ApplicationJob
  queue_as :default

  def perform
    Publication.where("created_at < ?", 7.days.ago).find_each(&:destroy)
  end
end
