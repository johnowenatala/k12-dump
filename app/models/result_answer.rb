class ResultAnswer < ApplicationRecord
  self.table_name = "Result_Answer"
  self.primary_key = nil

  belongs_to :result, foreign_key: "result_id"
  belongs_to :answer, foreign_key: "answer_id"
end

