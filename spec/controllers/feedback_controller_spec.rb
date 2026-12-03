require 'rails_helper'

RSpec.describe FeedbackController, type: :controller do
  let(:message) { 'a' * 20 }

  describe 'GET #report_bug' do
    it 'returns a successful response' do
      get :report_bug

      expect(response).to have_http_status(:success)
    end
  end

  describe 'GET #request_feature' do
    it 'returns a successful response' do
      get :request_feature

      expect(response).to have_http_status(:success)
    end
  end

  describe 'POST #submit_bug' do
    it 'rejects messages shorter than 20 characters' do
      expect do
        post :submit_bug, params: { email: 'test@example.com', message: 'short' }
      end.not_to change(FeedbackMessage, :count)

      expect(response).to redirect_to(root_path)
      expect(flash[:alert]).to eq('Message must be at least 20 characters long.')
      expect(session[:last_feedback_sent_at]).to be_nil
    end

    it 'accepts a message of exactly 20 characters' do
      expect do
        post :submit_bug, params: { email: 'test@example.com', message: 'a' * 20 }
      end.to change(FeedbackMessage, :count).by(1)
    end

    it 'rejects a malformed e-mail address' do
      post :submit_bug, params: { email: 'not-an-e-mail', message: message }

      expect(FeedbackMessage.count).to be_zero
      expect(flash[:alert]).to include('does not look like an e-mail address')
    end

    it 'stores the bug report and the rate limit timestamp' do
      expect do
        post :submit_bug, params: { email: 'test@example.com', message: message }
      end.to change(FeedbackMessage, :count).by(1)

      feedback = FeedbackMessage.last
      expect(feedback.kind).to eq('bug_report')
      expect(feedback.email).to eq('test@example.com')
      expect(feedback.message).to eq(message)
      expect(feedback.user).to be_nil
      expect(response).to redirect_to(root_path)
      expect(flash[:notice]).to eq("Thank you for your feedback! We'll review it shortly.")
      expect(session[:last_feedback_sent_at]).to be_present
    end

    it 'stores the signed-in user and their e-mail' do
      user = create(:user)
      session[:user_id] = user.id

      post :submit_bug, params: { email: 'someone-else@example.com', message: message }

      expect(FeedbackMessage.last.user).to eq(user)
      expect(FeedbackMessage.last.email).to eq(user.email)
    end
  end

  describe 'POST #submit_feature' do
    it 'stores a feature request' do
      post :submit_feature, params: { email: 'test@example.com', message: message }

      expect(FeedbackMessage.last.kind).to eq('feature_request')
    end
  end

  describe 'rate limiting' do
    it 'rejects a second message within a minute' do
      session[:last_feedback_sent_at] = Time.current.to_i - 30
      request.env['HTTP_REFERER'] = '/report-bug'

      expect do
        post :submit_bug, params: { email: 'test@example.com', message: message }
      end.not_to change(FeedbackMessage, :count)

      expect(response).to redirect_to('/report-bug')
      expect(flash[:alert]).to include('Please wait')
    end
  end
end
