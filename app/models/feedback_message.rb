# A bug report or feature request sent through the feedback forms.
# Admins read them in the app; nothing is e-mailed.
class FeedbackMessage < ApplicationRecord
  MIN_MESSAGE_LENGTH = 100
  TOO_SHORT_MESSAGE = 'must be at least 100 characters long.'.freeze

  belongs_to :user, optional: true

  scope :newest_first, -> { order(created_at: :desc) }

  enum :kind, { bug_report: 0, feature_request: 1 }, validate: true

  validates :kind, presence: true
  validates :email, presence: true, format: { with: /\A\S+@\S+\z/, message: 'does not look like an e-mail address' }
  validates :message, presence: true, length: { minimum: MIN_MESSAGE_LENGTH, message: TOO_SHORT_MESSAGE }
end
