class Result < ApplicationRecord
  self.table_name = "Result"

  # Validations
  validates :quiz_id, presence: true
  validates :createdAt, presence: true
  validates :seed, presence: true

  # Associations
  belongs_to :quiz, class_name: "Quiz", foreign_key: "quiz_id"
  belongs_to :user, class_name: "User", foreign_key: "user_id", optional: true
  belongs_to :anonymous_user, class_name: "AnonymousUser", foreign_key: "anonymousUser_id", optional: true

  has_many :result_answers, class_name: "ResultAnswer", foreign_key: "result_id"
  has_many :answers, through: :result_answers
  has_many :result_quiz_section_results, class_name: "ResultQuizSectionResult", foreign_key: "result_id"
  has_many :quiz_section_results, through: :result_quiz_section_results
end

