class Skin < ApplicationRecord
  self.table_name = "Skin"

  has_many :site_configurations, class_name: "SiteConfiguration", foreign_key: "skin_id"
  has_many :skin_params, class_name: "SkinParams", foreign_key: "skin_id"
  has_many :skin_generated_asset_resource_templates, class_name: "SkinGeneratedAssetResourceTemplate", foreign_key: "skin_id"
end

