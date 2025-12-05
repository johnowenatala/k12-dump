class Site < ApplicationRecord
  self.table_name = "Site"

  # Validations
  validates :name, presence: true
  validates :webTrackingCode, uniqueness: true, allow_nil: true

  # Associations
  belongs_to :current_configuration, class_name: "SiteConfiguration", foreign_key: "currentConfiguration_id", optional: true
  belongs_to :root_folder, class_name: "Folder", foreign_key: "rootFolder_id", optional: true
  belongs_to :trash_folder, class_name: "Folder", foreign_key: "trashFolder_id", optional: true

  has_one :main_site, class_name: "MainSite", foreign_key: "id"
  has_one :school, class_name: "School", foreign_key: "id"
  has_one :supporter, class_name: "Supporter", foreign_key: "id"

  has_many :user_site_relationships, class_name: "UserSiteRelationship", foreign_key: "site_id"
  has_many :users, through: :user_site_relationships
  has_many :resources, class_name: "Resource", foreign_key: "site_id"
  has_many :groups, class_name: "Group", foreign_key: "site_id"
  has_many :embedded_resources, class_name: "EmbeddedResource", foreign_key: "site_id"
  has_many :doc_requests, class_name: "DocRequest", foreign_key: "site_id"
  has_many :doc_request_permissions, class_name: "DocRequestPermission", foreign_key: "site_id"
  has_many :school_informations, class_name: "SchoolInformation", foreign_key: "site_id"
  has_many :site_configurations, class_name: "SiteConfiguration", foreign_key: "site_id"
  has_many :site_hostnames, class_name: "SiteHostname", foreign_key: "Site_id"
  has_many :site_resource_types, class_name: "SiteResourceType", foreign_key: "site"
  has_many :site_extension_headers, class_name: "SiteExtensionHeader", foreign_key: "Site_id"
  has_many :extension_headers, through: :site_extension_headers, source: :extension_header
  has_many :registries, class_name: "Registry", foreign_key: "site_id"
  has_many :moderation_infos, class_name: "ModerationInfo", foreign_key: "site_id"
  has_many :site_notifications, class_name: "SiteNotification", foreign_key: "owner_id"
  has_many :site_notification_containers, class_name: "SiteNotificationContainer", foreign_key: "owner_id"
end

