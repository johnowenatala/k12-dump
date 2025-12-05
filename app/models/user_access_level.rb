class UserAccessLevel < ApplicationRecord
  self.table_name = "UserAccessLevel"
  self.primary_key = nil

  belongs_to :resource_permission, foreign_key: "resourcePermission"
  belongs_to :user, foreign_key: "user"
end

