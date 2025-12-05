class Answer < ApplicationRecord
  self.table_name = "Answer"

  # Validations
  validates :question_id, presence: true

  # Associations
  belongs_to :question, class_name: "Question", foreign_key: "question_id"
  has_one :multiple_choice_answer, class_name: "MultipleChoiceAnswer", foreign_key: "id"
  has_many :result_answers, class_name: "ResultAnswer", foreign_key: "answer_id"
  has_many :results, through: :result_answers
end

