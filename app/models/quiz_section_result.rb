class QuizSectionResult < ApplicationRecord
  self.table_name = "QuizSectionResult"

  # Validations
  validates :quizSection_id, presence: true

  # Associations
  belongs_to :quiz_section, class_name: "QuizSection", foreign_key: "quizSection_id"
  has_one :multiple_choice_quiz_section_result, class_name: "MultipleChoiceQuizSectionResult", foreign_key: "id"
  has_many :result_quiz_section_results, class_name: "ResultQuizSectionResult", foreign_key: "quizSectionResult_id"
  has_many :results, through: :result_quiz_section_results
end

