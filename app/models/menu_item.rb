class MenuItem < ApplicationRecord
  self.table_name = "MenuItem"

  # Validations
  validates :name, presence: true
  validates :sortOrder, presence: true
  validates :container, inclusion: { in: [true, false] }

  # Associations
  has_many :menu_menu_items, class_name: "MenuMenuItem", foreign_key: "menuItems_id"
  has_many :menus, through: :menu_menu_items
  has_many :menu_item_menu_items, class_name: "MenuItemMenuItem", foreign_key: "MenuItem_id"
  has_many :child_menu_items, through: :menu_item_menu_items, source: :menu_item
  has_many :parent_menu_item_relations, class_name: "MenuItemMenuItem", foreign_key: "menuItems_id"
  has_many :parent_menu_items, through: :parent_menu_item_relations, source: :parent_menu_item
end

