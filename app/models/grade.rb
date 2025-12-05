class Grade < ApplicationRecord
  self.table_name = "Grade"

  # Validations
  validates :name, presence: true

  # Associations
  has_many :units, class_name: "Unit", foreign_key: "grade_id"
  has_many :grade_subjects, class_name: "GradeSubject", foreign_key: "grades_id"
  has_many :subjects, through: :grade_subjects
  has_many :quizzes, class_name: "Quiz", foreign_key: "grade_id"
end

