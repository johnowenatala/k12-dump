class ResourcePermission < ApplicationRecord
  self.table_name = "ResourcePermission"

  # Validations
  validates :everyoneAccess, presence: true
  validates :usersAccess, presence: true
  validates :owner_id, presence: true

  # Associations
  belongs_to :owner, class_name: "User", foreign_key: "owner_id"
  has_one :resource, class_name: "Resource", foreign_key: "permission_id"
  has_many :group_access_levels, class_name: "GroupAccessLevel", foreign_key: "resourcePermission"
  has_many :groups, through: :group_access_levels
  has_many :user_access_levels, class_name: "UserAccessLevel", foreign_key: "resourcePermission"
  has_many :users, through: :user_access_levels
end

