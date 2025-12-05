class Content < ApplicationRecord
  self.table_name = "Content"

  # Validations
  validates :description, presence: true
  validates :unit_id, presence: true

  # Associations
  belongs_to :unit, class_name: "Unit", foreign_key: "unit_id"
  has_many :questions, class_name: "Question", foreign_key: "content_id"
  has_many :quiz_contents, class_name: "QuizContent", foreign_key: "contents_id"
  has_many :quizzes, through: :quiz_contents
end

