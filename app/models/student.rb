class Student < ApplicationRecord
  self.table_name = "Student"

  belongs_to :profile, foreign_key: "id"
end

