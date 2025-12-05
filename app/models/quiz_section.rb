class QuizSection < ApplicationRecord
  self.table_name = "QuizSection"

  # Validations
  validates :sortOrder, presence: true
  validates :quiz_id, presence: true

  # Associations
  belongs_to :quiz, class_name: "Quiz", foreign_key: "quiz_id"
  has_many :quiz_section_results, class_name: "QuizSectionResult", foreign_key: "quizSection_id"
  has_one :multiple_choice_quiz_section, class_name: "MultipleChoiceQuizSection", foreign_key: "id"
end

