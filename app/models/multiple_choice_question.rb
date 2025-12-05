class MultipleChoiceQuestion < ApplicationRecord
  self.table_name = "MultipleChoiceQuestion"

  # Validations
  validates :correctAnswer_id, presence: true

  # Associations
  belongs_to :question, foreign_key: "id"
  belongs_to :correct_answer, class_name: "AnswerChoice", foreign_key: "correctAnswer_id"
  has_many :answer_choices, class_name: "AnswerChoice", foreign_key: "question_id"
  has_many :multiple_choice_quiz_section_questions, class_name: "MultipleChoiceQuizSectionMultipleChoiceQuestion", foreign_key: "questions_id"
end

