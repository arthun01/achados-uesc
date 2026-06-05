class Comment < ApplicationRecord
  include Comment::Nameable

  belongs_to :publication

  validates :content, presence: true, length: { maximum: 280 }
  validates :author_name, presence: true
  validates :session_hash, presence: true

  broadcasts_to :publication, inserts_by: :append
end
