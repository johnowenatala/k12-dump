class AnswerChoice < ApplicationRecord
  self.table_name = "AnswerChoice"

  # Validations
  validates :text, presence: true

  # Associations
  belongs_to :question, class_name: "MultipleChoiceQuestion", foreign_key: "question_id", optional: true
  has_many :multiple_choice_answers, class_name: "MultipleChoiceAnswer", foreign_key: "answerChoice_id"
  has_many :multiple_choice_questions, class_name: "MultipleChoiceQuestion", foreign_key: "correctAnswer_id"
end

