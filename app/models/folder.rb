class Folder < ApplicationRecord
  self.table_name = "Folder"

  belongs_to :resource, foreign_key: "id"
  has_many :child_resources, class_name: "Resource", foreign_key: "parent_id"
  has_many :sites_as_root, class_name: "Site", foreign_key: "rootFolder_id"
  has_many :sites_as_trash, class_name: "Site", foreign_key: "trashFolder_id"
  has_many :resource_indices_as_ancestor, class_name: "ResourceIndex", foreign_key: "ancestor_id"
  has_many :descendant_resources, through: :resource_indices_as_ancestor, source: :resource
end

