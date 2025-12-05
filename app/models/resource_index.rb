class ResourceIndex < ApplicationRecord
  self.table_name = "ResourceIndex"
  self.primary_key = nil

  belongs_to :resource, foreign_key: "resource_id"
  belongs_to :ancestor, class_name: "Folder", foreign_key: "ancestor_id"
end

