class CommentsComment < ApplicationRecord
  self.table_name = "Comments_Comment"
  self.primary_key = nil

  belongs_to :comments, foreign_key: ["Comments_forId", "Comments_forType"], primary_key: ["forId", "forType"]
  belongs_to :comment, foreign_key: "comments_id"
end

