class News < ApplicationRecord
  self.table_name = "News"

  # Validations
  validates :supportAnonymousComments, inclusion: { in: [true, false] }
  validates :supportComments, inclusion: { in: [true, false] }

  # Associations
  belongs_to :resource, foreign_key: "id"
  has_many :news_posts, class_name: "NewsPost", foreign_key: "newsParent_id"
end

