class NewsPost < ApplicationRecord
  self.table_name = "NewsPost"

  # Validations
  validates :title, presence: true
  validates :content_id, presence: true
  validates :newsParent_id, presence: true
  validates :publishedBy_id, presence: true
  validates :published, inclusion: { in: [true, false] }

  # Associations
  belongs_to :news_parent, class_name: "News", foreign_key: "newsParent_id"
  belongs_to :content, class_name: "SimpleTextEmbeddedResourceContainer", foreign_key: "content_id"
  belongs_to :more_content, class_name: "SimpleTextEmbeddedResourceContainer", foreign_key: "moreContent_id", optional: true
  belongs_to :published_by, class_name: "User", foreign_key: "publishedBy_id"
end

