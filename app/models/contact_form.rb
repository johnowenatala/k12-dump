class ContactForm < ApplicationRecord
  self.table_name = "ContactForm"

  belongs_to :resource, foreign_key: "id"
end

