class User < ApplicationRecord
  self.table_name = "User"

  # Validations
  validates :username, presence: true, uniqueness: true
  validates :password, presence: true
  validates :email, uniqueness: true, allow_nil: true
  validates :rut, uniqueness: true, allow_nil: true

  # Associations
  has_many :user_site_relationships, class_name: "UserSiteRelationship", foreign_key: "user_id"
  has_many :sites, through: :user_site_relationships
  has_many :profiles, class_name: "Profile", foreign_key: "userSiteRelationship_id", through: :user_site_relationships

  has_many :comments, class_name: "Comment", foreign_key: "author_id"
  has_many :questions, class_name: "Question", foreign_key: "author_id"
  has_many :messages_sent, class_name: "Message", foreign_key: "from_id"
  has_many :notifications_sent, class_name: "Notification", foreign_key: "from_id"
  has_many :message_box, class_name: "MessageBox", foreign_key: "owner_id"
  has_many :doc_requests, class_name: "DocRequest", foreign_key: "owner_id"
  has_many :doc_requests_last_changed, class_name: "DocRequest", foreign_key: "lastChangedBy_id"
  has_many :resource_permissions, class_name: "ResourcePermission", foreign_key: "owner_id"
  has_many :delivery_data, class_name: "DeliveryData", foreign_key: "user_id"
  has_many :results, class_name: "Result", foreign_key: "user_id"
  has_many :moderation_histories, class_name: "ModerationHistory", foreign_key: "user_id"
  has_many :registries, class_name: "Registry", foreign_key: "user_id"

  has_many :group_owners, class_name: "GroupOwners", foreign_key: "users_id"
  has_many :groups_owned, through: :group_owners, source: :group
  has_many :group_users, class_name: "GroupUser", foreign_key: "users_id"
  has_many :groups, through: :group_users, source: :group

  has_many :user_access_levels, class_name: "UserAccessLevel", foreign_key: "user"
end

