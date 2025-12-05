class MessageBox < ApplicationRecord
  self.table_name = "MessageBox"

  # Validations
  validates :owner_id, presence: true, uniqueness: true

  # Associations
  belongs_to :owner, class_name: "User", foreign_key: "owner_id"
  has_many :message_box_inboxes, class_name: "MessageBoxInbox", foreign_key: "messagebox"
  has_many :inbox_messages, through: :message_box_inboxes, source: :message
  has_many :message_box_sent_messages, class_name: "MessageBoxSentMessage", foreign_key: "messagebox"
  has_many :sent_messages, through: :message_box_sent_messages, source: :message
end

