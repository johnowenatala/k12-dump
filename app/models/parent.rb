class Parent < ApplicationRecord
  self.table_name = "Parent"

  belongs_to :profile, foreign_key: "id"
end

