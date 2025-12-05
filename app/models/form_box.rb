class FormBox < ApplicationRecord
  self.table_name = "FormBox"

  # Validations
  validates :instructions, presence: true
  validates :allowAnonymousDeliveries, inclusion: { in: [true, false] }

  # Associations
  belongs_to :resource, foreign_key: "id"
  belongs_to :file, class_name: "EmbeddedFile", foreign_key: "file_id", optional: true
  has_many :form_box_data, class_name: "FormBoxData", foreign_key: "formbox_id"
  has_many :deliveries, through: :form_box_data, source: :delivery_data
end

