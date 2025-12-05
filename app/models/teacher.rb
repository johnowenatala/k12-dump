class Teacher < ApplicationRecord
  self.table_name = "Teacher"

  belongs_to :profile, foreign_key: "id"
end

