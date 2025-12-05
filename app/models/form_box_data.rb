class FormBoxData < ApplicationRecord
  self.table_name = "FormBoxData"
  self.primary_key = nil

  belongs_to :form_box, foreign_key: "formbox_id"
  belongs_to :delivery_data, foreign_key: "deliveries_id"
end

