class MultipleChoiceAnswer < ApplicationRecord
  self.table_name = "MultipleChoiceAnswer"

  # Associations
  belongs_to :answer, foreign_key: "id"
  belongs_to :answer_choice, class_name: "AnswerChoice", foreign_key: "answerChoice_id", optional: true
end

