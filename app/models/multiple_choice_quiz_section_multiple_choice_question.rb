class MultipleChoiceQuizSectionMultipleChoiceQuestion < ApplicationRecord
  self.table_name = "MultipleChoiceQuizSection_MultipleChoiceQuestion"
  self.primary_key = nil

  belongs_to :multiple_choice_quiz_section, foreign_key: "MultipleChoiceQuizSection_id"
  belongs_to :multiple_choice_question, foreign_key: "questions_id"
end

