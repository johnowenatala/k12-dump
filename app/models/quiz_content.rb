class QuizContent < ApplicationRecord
  self.table_name = "Quiz_Content"
  self.primary_key = nil

  belongs_to :quiz, foreign_key: "Quiz_id"
  belongs_to :content, foreign_key: "contents_id"
end

