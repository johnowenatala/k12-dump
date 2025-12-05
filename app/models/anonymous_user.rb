class AnonymousUser < ApplicationRecord
  self.table_name = "AnonymousUser"

  # Associations
  has_many :delivery_data, class_name: "DeliveryData", foreign_key: "anonymousUser_id"
  has_many :results, class_name: "Result", foreign_key: "anonymousUser_id"
end

