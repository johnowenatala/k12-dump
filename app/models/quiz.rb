class Quiz < ApplicationRecord
  self.table_name = "Quiz"

  # Validations
  validates :status, presence: true

  # Associations
  belongs_to :resource, foreign_key: "id"
  belongs_to :grade, class_name: "Grade", foreign_key: "grade_id", optional: true
  belongs_to :subject, class_name: "Subject", foreign_key: "subject_id", optional: true

  has_many :quiz_sections, class_name: "QuizSection", foreign_key: "quiz_id"
  has_many :quiz_contents, class_name: "QuizContent", foreign_key: "Quiz_id"
  has_many :contents, through: :quiz_contents
  has_many :results, class_name: "Result", foreign_key: "quiz_id"
end

