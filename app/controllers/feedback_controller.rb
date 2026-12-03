# FeedbackController receives bug reports and feature requests from the
# feedback forms and stores them for the admins to read. Nothing is e-mailed.
class FeedbackController < ApplicationController
  RATE_LIMIT_SECONDS = 60

  before_action :check_rate_limit, only: %i[submit_bug submit_feature]

  def report_bug; end

  def request_feature; end

  def submit_bug
    submit(:bug_report)
  end

  def submit_feature
    submit(:feature_request)
  end

  private

  def submit(kind)
    feedback = FeedbackMessage.new(kind: kind, email: feedback_email, message: params[:message], user: current_user)

    unless feedback.save
      flash[:alert] = feedback.errors.full_messages.join(' ')
      redirect_back_or_to(root_path) and return
    end

    # Store timestamp in session
    session[:last_feedback_sent_at] = Time.current.to_i

    flash[:notice] = 'Thank you for your feedback! We\'ll review it shortly.'
    redirect_to root_path
  end

  def feedback_email
    current_user&.email || params[:email]
  end

  def check_rate_limit
    last_sent_at = session[:last_feedback_sent_at]
    return unless last_sent_at && (Time.current.to_i - last_sent_at) < RATE_LIMIT_SECONDS

    time_left = RATE_LIMIT_SECONDS - (Time.current.to_i - last_sent_at)
    flash[:alert] = "Please wait #{time_left} more second(s) before sending another message."
    redirect_back_or_to(root_path) and return
  end
end
