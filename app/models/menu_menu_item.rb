class MenuMenuItem < ApplicationRecord
  self.table_name = "Menu_MenuItem"
  self.primary_key = nil

  belongs_to :menu, foreign_key: "Menu_id"
  belongs_to :menu_item, foreign_key: "menuItems_id"
end

