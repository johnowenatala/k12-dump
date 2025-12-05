class Comment < ApplicationRecord
  self.table_name = "Comment"

  # Associations
  belongs_to :author, class_name: "User", foreign_key: "author_id", optional: true
  belongs_to :comments_container, class_name: "Comments", foreign_key: ["container_forId", "container_forType"], primary_key: ["forId", "forType"], optional: true
  has_many :comments_comments, class_name: "CommentsComment", foreign_key: "comments_id"
  has_many :comments_containers, through: :comments_comments, source: :comments
end

