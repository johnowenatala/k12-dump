class Menu < ApplicationRecord
  self.table_name = "Menu"

  has_many :menu_menu_items, class_name: "MenuMenuItem", foreign_key: "Menu_id"
  has_many :menu_items, through: :menu_menu_items
  has_one :site_configuration, class_name: "SiteConfiguration", foreign_key: "mainMenu_id"
end

