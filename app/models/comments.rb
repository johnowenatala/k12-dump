class Comments < ApplicationRecord
  self.table_name = "Comments"
  self.primary_key = ["forId", "forType"]

  has_many :comments_comments, class_name: "CommentsComment", foreign_key: ["Comments_forId", "Comments_forType"], primary_key: ["forId", "forType"]
  has_many :comment_records, through: :comments_comments, source: :comment
  has_many :comments, class_name: "Comment", foreign_key: ["container_forId", "container_forType"], primary_key: ["forId", "forType"]
end

