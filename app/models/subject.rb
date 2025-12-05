class Subject < ApplicationRecord
  self.table_name = "Subject"

  # Validations
  validates :name, presence: true

  # Associations
  has_many :units, class_name: "Unit", foreign_key: "subject_id"
  has_many :grade_subjects, class_name: "GradeSubject", foreign_key: "subjects_id"
  has_many :grades, through: :grade_subjects
  has_many :quizzes, class_name: "Quiz", foreign_key: "subject_id"
end

