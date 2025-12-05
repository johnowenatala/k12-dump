class EmbeddedFile < ApplicationRecord
  self.table_name = "EmbeddedFile"

  # Validations
  validates :fileId, presence: true

  # Associations
  belongs_to :embedded_resource, foreign_key: "id"
  has_many :delivery_data, class_name: "DeliveryData", foreign_key: "file_id"
  has_many :form_boxes, class_name: "FormBox", foreign_key: "file_id"
  has_many :photo_album_image_data, class_name: "PhotoAlbumImageData", foreign_key: "image_id"
end

