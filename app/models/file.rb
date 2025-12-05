class File < ApplicationRecord
  self.table_name = "File"

  belongs_to :resource, foreign_key: "id"
end

