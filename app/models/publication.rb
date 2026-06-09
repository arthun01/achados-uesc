class Publication < ApplicationRecord
  enum :kind, { lost: 0, found: 1 }

  attr_accessor :contact_consent

  has_one_attached :image
  has_many :comments, dependent: :destroy

  scope :search_by_query, ->(query) {
    where("title ILIKE :q OR description ILIKE :q", q: "%#{query}%") if query.present?
  }
  scope :filter_by_category, ->(category) {
    where(category: category) if category.present?
  }
  scope :filter_by_kind, ->(kind) {
    where(kind: kind) if kind.present?
  }
  scope :active, -> { where(archived: false) }

  after_create_commit -> { broadcast_prepend_to "publications" }
  after_destroy_commit -> { broadcast_remove_to "publications" }

  before_validation :sanitize_contact_info

  CATEGORIES = [
    "Eletrônicos",
    "Documentos",
    "Acessórios",
    "Material Escolar",
    "Roupas",
    "Outros"
  ].freeze

  validates :title, :author_token, presence: true
  validates :image, presence: true, if: -> { found? && !archived? }
  validate :image_size_limit
  validates :category, inclusion: { in: CATEGORIES, allow_blank: true }

  validates :contact_consent, presence: { message: "deve ser aceito para disponibilizar o contato" }, if: -> { contact_info.present? }
  validates :contact_info, format: { with: /\A\d{10,11}\z/, message: "deve conter 10 ou 11 dígitos numéricos (DDD + número)" }, allow_blank: true

  private

  def sanitize_contact_info
    self.contact_info = contact_info.gsub(/\D/, "") if contact_info.present?
  end

  def image_size_limit
    if image.attached? && image.blob.byte_size > 6.megabytes
      errors.add(:image, :too_large, max_size: "6MB")
    end
  end
end
