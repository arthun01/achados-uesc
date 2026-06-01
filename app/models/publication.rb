class Publication < ApplicationRecord
  enum :kind, { lost: 0, found: 1 }
  enum :status, { active: 0, resolved: 1 }

  has_one_attached :image

  scope :search_by_query, ->(query) {
    where("title ILIKE :q OR description ILIKE :q", q: "%#{query}%") if query.present?
  }
  scope :filter_by_category, ->(category) {
    where(category: category) if category.present?
  }
  scope :filter_by_kind, ->(kind) {
    where(kind: kind) if kind.present?
  }

  after_create_commit -> { broadcast_prepend_to "publications" }
  after_update_commit -> { broadcast_remove_to "publications" if resolved? }
  after_destroy_commit -> { broadcast_remove_to "publications" }

  validates :title, :author_token, presence: true
  validates :image, presence: true, if: -> { found? }
  validate :image_size_limit

  private

  def image_size_limit
    if image.attached? && image.blob.byte_size > 6.megabytes
      errors.add(:image, :too_large, max_size: "6MB")
    end
  end
end
