class ResultQuizSectionResult < ApplicationRecord
  self.table_name = "Result_QuizSectionResult"
  self.primary_key = nil

  belongs_to :result, foreign_key: "result_id"
  belongs_to :quiz_section_result, foreign_key: "quizSectionResult_id"
end

