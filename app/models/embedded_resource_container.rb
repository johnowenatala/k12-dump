class EmbeddedResourceContainer < ApplicationRecord
  self.table_name = "EmbeddedResourceContainer"

  has_many :embedded_resources, class_name: "EmbeddedResource", foreign_key: "embeddedResourceContainer_id"
  has_one :simple_text_embedded_resource_container, class_name: "SimpleTextEmbeddedResourceContainer", foreign_key: "id"
  has_one :text_embedded_resource_container, class_name: "TextEmbeddedResourceContainer", foreign_key: "id"
end

