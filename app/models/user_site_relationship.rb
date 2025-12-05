class UserSiteRelationship < ApplicationRecord
  self.table_name = "UserSiteRelationship"

  # Associations
  belongs_to :user, class_name: "User", foreign_key: "user_id"
  belongs_to :site, class_name: "Site", foreign_key: "site_id"
  has_one :profile, class_name: "Profile", foreign_key: "userSiteRelationship_id"
end

