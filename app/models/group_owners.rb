class GroupOwners < ApplicationRecord
  self.table_name = "GroupOwners"
  self.primary_key = nil

  belongs_to :group, foreign_key: "groups_id"
  belongs_to :user, foreign_key: "users_id"
end

