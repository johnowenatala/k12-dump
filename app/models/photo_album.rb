class PhotoAlbum < ApplicationRecord
  self.table_name = "PhotoAlbum"

  # Validations
  validates :supportAnonymousComments, inclusion: { in: [true, false] }
  validates :supportComments, inclusion: { in: [true, false] }

  # Associations
  belongs_to :resource, foreign_key: "id"
  has_many :photo_album_embedded_files, class_name: "PhotoAlbumEmbeddedFile", foreign_key: "PhotoAlbum_id"
  has_many :images, through: :photo_album_embedded_files, source: :embedded_file
  has_many :photo_album_image_data, class_name: "PhotoAlbumPhotoAlbumImageData", foreign_key: "PhotoAlbum_id"
  has_many :images_data, through: :photo_album_image_data, source: :photo_album_image_data
end

