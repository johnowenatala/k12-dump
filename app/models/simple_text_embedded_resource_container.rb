class SimpleTextEmbeddedResourceContainer < ApplicationRecord
  self.table_name = "SimpleTextEmbeddedResourceContainer"

  # Validations
  validates :text, presence: true

  # Associations
  belongs_to :embedded_resource_container, foreign_key: "id"
  has_many :questions, class_name: "Question", foreign_key: "container_id"
  has_many :news_posts_as_content, class_name: "NewsPost", foreign_key: "content_id"
  has_many :news_posts_as_more_content, class_name: "NewsPost", foreign_key: "moreContent_id"
  has_many :versioned_document_data, class_name: "VersionedDocumentData", foreign_key: "container_id"
end

