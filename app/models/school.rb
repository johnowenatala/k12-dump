class School < ApplicationRecord
  self.table_name = "School"

  belongs_to :site, foreign_key: "id"
  belongs_to :supporter, class_name: "Supporter", foreign_key: "supporter_id", optional: true
  has_many :school_education_types, class_name: "SchoolEducationTypes", foreign_key: "School_id"
end

