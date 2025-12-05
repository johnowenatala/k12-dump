class MultipleChoiceQuizSection < ApplicationRecord
  self.table_name = "MultipleChoiceQuizSection"

  # Validations
  validates :alternativesQuantity, presence: true

  # Associations
  belongs_to :quiz_section, foreign_key: "id"
  has_many :multiple_choice_quiz_section_questions, class_name: "MultipleChoiceQuizSectionMultipleChoiceQuestion", foreign_key: "MultipleChoiceQuizSection_id"
  has_many :questions, through: :multiple_choice_quiz_section_questions, source: :multiple_choice_question
end

