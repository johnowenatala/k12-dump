class Message < ApplicationRecord
  self.table_name = "Message"

  # Validations
  validates :subject, presence: true
  validates :from_id, presence: true

  # Associations
  belongs_to :from, class_name: "User", foreign_key: "from_id"
  belongs_to :reply_of, class_name: "Message", foreign_key: "replyOf_id", optional: true
  has_many :replies, class_name: "Message", foreign_key: "replyOf_id"
  has_many :message_destinataries, class_name: "MessageDestinataries", foreign_key: "Message_id"
  has_many :destinataries, through: :message_destinataries, source: :user
  has_many :message_destinies, class_name: "MessageDestiny", foreign_key: "message"
  has_many :message_files, class_name: "MessageFiles", foreign_key: "message_id"
  has_many :message_box_inboxes, class_name: "MessageBoxInbox", foreign_key: "message"
  has_many :message_boxes, through: :message_box_inboxes
  has_many :message_box_sent_messages, class_name: "MessageBoxSentMessage", foreign_key: "sent_id"
end

