class DeliveryData < ApplicationRecord
  self.table_name = "DeliveryData"

  # Validations
  validates :feedbackSent, inclusion: { in: [true, false] }

  # Associations
  belongs_to :file, class_name: "EmbeddedFile", foreign_key: "file_id", optional: true
  belongs_to :user, class_name: "User", foreign_key: "user_id", optional: true
  belongs_to :anonymous_user, class_name: "AnonymousUser", foreign_key: "anonymousUser_id", optional: true
  has_one :form_box_data, class_name: "FormBoxData", foreign_key: "deliveries_id"
  has_one :form_box, through: :form_box_data
end

