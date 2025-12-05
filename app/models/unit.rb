class Unit < ApplicationRecord
  self.table_name = "Unit"

  # Validations
  validates :name, presence: true
  validates :grade_id, presence: true
  validates :subject_id, presence: true

  # Associations
  belongs_to :grade, class_name: "Grade", foreign_key: "grade_id"
  belongs_to :subject, class_name: "Subject", foreign_key: "subject_id"
  has_many :contents, class_name: "Content", foreign_key: "unit_id"
end

