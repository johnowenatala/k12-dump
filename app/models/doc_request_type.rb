class DocRequestType < ApplicationRecord
  self.table_name = "DocRequestType"

  # Validations
  validates :supporter_id, presence: true
  validates :active, inclusion: { in: [true, false] }

  # Associations
  belongs_to :supporter, class_name: "Supporter", foreign_key: "supporter_id"
  has_many :doc_requests, class_name: "DocRequest", foreign_key: "docRequestType_id"
end

