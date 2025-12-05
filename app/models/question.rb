class Question < ApplicationRecord
  self.table_name = "Question"

  # Validations
  validates :container_id, presence: true
  validates :content_id, presence: true
  validates :author_id, presence: true
  validates :createdAt, presence: true
  validates :lastModified, presence: true
  validates :plainText, presence: true

  # Associations
  belongs_to :container, class_name: "SimpleTextEmbeddedResourceContainer", foreign_key: "container_id"
  belongs_to :content, class_name: "Content", foreign_key: "content_id"
  belongs_to :author, class_name: "User", foreign_key: "author_id"

  has_many :answers, class_name: "Answer", foreign_key: "question_id"
  has_one :multiple_choice_question, class_name: "MultipleChoiceQuestion", foreign_key: "id"
end

