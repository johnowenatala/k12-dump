class MultipleChoiceQuizSectionResult < ApplicationRecord
  self.table_name = "MultipleChoiceQuizSectionResult"

  # Validations
  validates :correctAnswers, presence: true
  validates :wrongAnswers, presence: true
  validates :omittedAnswers, presence: true

  # Associations
  belongs_to :quiz_section_result, foreign_key: "id"
end

