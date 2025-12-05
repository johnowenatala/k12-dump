class MenuItemMenuItem < ApplicationRecord
  self.table_name = "MenuItem_MenuItem"
  self.primary_key = nil

  belongs_to :parent_menu_item, foreign_key: "MenuItem_id", class_name: "MenuItem"
  belongs_to :menu_item, foreign_key: "menuItems_id", class_name: "MenuItem"
end

