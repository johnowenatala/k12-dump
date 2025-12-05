class SiteConfiguration < ApplicationRecord
  self.table_name = "SiteConfiguration"

  # Validations
  validates :mainMenu_id, presence: true, uniqueness: true
  validates :skin_id, presence: true

  # Associations
  belongs_to :site, class_name: "Site", foreign_key: "site_id", optional: true
  belongs_to :index_resource, class_name: "Resource", foreign_key: "indexResource_id", optional: true
  belongs_to :main_menu, class_name: "Menu", foreign_key: "mainMenu_id"
  belongs_to :skin, class_name: "Skin", foreign_key: "skin_id"
  has_many :sites, class_name: "Site", foreign_key: "currentConfiguration_id"
end

