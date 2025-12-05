class EmbeddedResource < ApplicationRecord
  self.table_name = "EmbeddedResource"

  # Validations
  validates :size, presence: true
  validates :resource_id, presence: true
  validates :site_id, presence: true
  validates :type_id, presence: true

  # Associations
  belongs_to :embedded_resource_container, class_name: "EmbeddedResourceContainer", foreign_key: "embeddedResourceContainer_id", optional: true
  belongs_to :resource, class_name: "Resource", foreign_key: "resource_id"
  belongs_to :site, class_name: "Site", foreign_key: "site_id"
  belongs_to :embedded_resource_type, class_name: "EmbeddedResourceType", foreign_key: "type_id"
  has_one :embedded_file, class_name: "EmbeddedFile", foreign_key: "id"
end

