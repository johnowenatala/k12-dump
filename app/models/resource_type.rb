class ResourceType < ApplicationRecord
  self.table_name = "ResourceType"

  # Validations
  validates :version, presence: true

  # Associations
  has_many :resources, class_name: "Resource", foreign_key: "type_id"
  has_many :site_resource_types, class_name: "SiteResourceType", foreign_key: "resourceType"
  has_many :sites, through: :site_resource_types
end

