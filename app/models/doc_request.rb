class DocRequest < ApplicationRecord
  self.table_name = "DocRequest"

  # Validations
  validates :owner_id, presence: true
  validates :site_id, presence: true
  validates :docRequestType_id, presence: true
  validates :requestState, presence: true

  # Associations
  belongs_to :owner, class_name: "User", foreign_key: "owner_id"
  belongs_to :site, class_name: "Site", foreign_key: "site_id"
  belongs_to :doc_request_type, class_name: "DocRequestType", foreign_key: "docRequestType_id"
  belongs_to :last_changed_by, class_name: "User", foreign_key: "lastChangedBy_id", optional: true
end

