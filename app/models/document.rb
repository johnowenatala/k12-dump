class Document < ApplicationRecord
  self.table_name = "Document"

  belongs_to :resource, foreign_key: "id"
end

