class GenericProfile < ApplicationRecord
  self.table_name = "GenericProfile"

  belongs_to :profile, foreign_key: "id"
end

