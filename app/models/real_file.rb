class RealFile < ApplicationRecord
  self.table_name = "RealFile"

  # Validations
  validates :contentType, presence: true

  # Associations
  belongs_to :owner, class_name: "Resource", foreign_key: "owner_id", optional: true
end

