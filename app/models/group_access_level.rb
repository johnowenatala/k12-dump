class GroupAccessLevel < ApplicationRecord
  self.table_name = "GroupAccessLevel"
  self.primary_key = nil

  belongs_to :resource_permission, foreign_key: "resourcePermission"
  belongs_to :group, foreign_key: "group"
end

