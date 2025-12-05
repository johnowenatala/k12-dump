class Profile < ApplicationRecord
  self.table_name = "Profile"

  # Associations
  belongs_to :user_site_relationship, class_name: "UserSiteRelationship", foreign_key: "userSiteRelationship_id"

  # Single Table Inheritance
  has_one :student, class_name: "Student", foreign_key: "id"
  has_one :teacher, class_name: "Teacher", foreign_key: "id"
  has_one :parent, class_name: "Parent", foreign_key: "id"
  has_one :generic_profile, class_name: "GenericProfile", foreign_key: "id"

  def user
    user_site_relationship&.user
  end

  def site
    user_site_relationship&.site
  end
end

