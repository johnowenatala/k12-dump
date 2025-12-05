class DocRequestPermission < ApplicationRecord
  self.table_name = "DocRequestPermission"

  belongs_to :user, class_name: "User", foreign_key: "user_id", optional: true
  belongs_to :site, class_name: "Site", foreign_key: "site_id", optional: true
end

