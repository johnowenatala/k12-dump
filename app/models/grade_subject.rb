class GradeSubject < ApplicationRecord
  self.table_name = "Grade_Subject"
  self.primary_key = nil

  belongs_to :grade, foreign_key: "grades_id"
  belongs_to :subject, foreign_key: "subjects_id"
end

