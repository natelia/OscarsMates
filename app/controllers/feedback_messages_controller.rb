# Lists the feedback messages for admins, newest first.
class FeedbackMessagesController < ApplicationController
  before_action :require_admin

  def index
    @feedback_messages = FeedbackMessage.includes(:user).newest_first
  end
end
