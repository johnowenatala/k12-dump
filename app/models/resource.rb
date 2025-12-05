class Resource < ApplicationRecord
  self.table_name = "Resource"

  # Validations
  validates :name, presence: true
  validates :permission_id, presence: true, uniqueness: true

  # Associations
  belongs_to :site, class_name: "Site", foreign_key: "site_id"
  belongs_to :resource_type, class_name: "ResourceType", foreign_key: "type_id"
  belongs_to :permission, class_name: "ResourcePermission", foreign_key: "permission_id"
  belongs_to :parent, class_name: "Folder", foreign_key: "parent_id", optional: true

  has_many :embedded_resources, class_name: "EmbeddedResource", foreign_key: "resource_id"
  has_many :resource_indices, class_name: "ResourceIndex", foreign_key: "resource_id"
  has_many :ancestors, through: :resource_indices, source: :ancestor
  has_many :versioned_resource_data_indices, class_name: "VersionedResourceDataIndex", foreign_key: "resource_id"
  has_many :versioned_resource_data, through: :versioned_resource_data_indices

  # Polymorphic associations for resource types
  has_one :file_resource, class_name: "File", foreign_key: "id"
  has_one :folder_resource, class_name: "Folder", foreign_key: "id"
  has_one :document_resource, class_name: "Document", foreign_key: "id"
  has_one :contact_form, class_name: "ContactForm", foreign_key: "id"
  has_one :form_box, class_name: "FormBox", foreign_key: "id"
  has_one :news, class_name: "News", foreign_key: "id"
  has_one :photo_album, class_name: "PhotoAlbum", foreign_key: "id"
  has_one :quiz, class_name: "Quiz", foreign_key: "id"

  has_many :real_files, class_name: "RealFile", foreign_key: "owner_id"
  has_many :registries, class_name: "Registry", foreign_key: "resourceReference_id"
end

