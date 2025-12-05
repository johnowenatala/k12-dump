class Supporter < ApplicationRecord
  self.table_name = "Supporter"

  # Validations
  validates :type, presence: true

  # Associations
  belongs_to :site, foreign_key: "id"
  has_one :school, class_name: "School", foreign_key: "supporter_id"
  has_many :doc_request_types, class_name: "DocRequestType", foreign_key: "supporter_id"
  has_many :doc_request_activations, class_name: "DocRequestActivation", foreign_key: "supporter_id"
end

