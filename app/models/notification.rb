class Notification < ApplicationRecord
  self.table_name = "Notification"

  # Validations
  validates :message, presence: true
  validates :from_id, presence: true

  # Associations
  belongs_to :from, class_name: "User", foreign_key: "from_id"
  has_one :site_notification, class_name: "SiteNotification", foreign_key: "id"
  has_many :site_notification_container_notifications, class_name: "SiteNotificationContainerNotification", foreign_key: "sentNotifications_id"
  has_many :site_notification_containers_sent, through: :site_notification_container_notifications, source: :site_notification_container
  has_many :site_notification_container_received_notifications, class_name: "SiteNotificationContainerReceivedNotifications", foreign_key: "notification"
  has_many :site_notification_containers_received, through: :site_notification_container_received_notifications, source: :site_notification_container
end

