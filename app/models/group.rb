class Group < ApplicationRecord
  self.table_name = "Group"

  # Validations
  validates :joinPolicy, presence: true
  validates :name, presence: true
  validates :system, inclusion: { in: [true, false] }

  # Associations
  belongs_to :site, class_name: "Site", foreign_key: "site_id", optional: true
  has_many :group_owners, class_name: "GroupOwners", foreign_key: "groups_id"
  has_many :owners, through: :group_owners, source: :user
  has_many :group_users, class_name: "GroupUser", foreign_key: "groups_id"
  has_many :users, through: :group_users
  has_many :group_access_levels, class_name: "GroupAccessLevel", foreign_key: "group"
  has_many :resource_permissions, through: :group_access_levels
end

