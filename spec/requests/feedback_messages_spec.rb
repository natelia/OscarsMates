require 'rails_helper'

RSpec.describe 'FeedbackMessages', type: :request do
  let(:admin) { create(:user, :admin) }
  let(:user) { create(:user) }

  def sign_in(user)
    post create_session_path, params: { email: user.email, password: 'password' }
  end

  describe 'GET /index' do
    it 'redirects visitors' do
      get feedback_messages_path

      expect(response).to redirect_to(root_url)
      expect(flash[:alert]).to eq('Unauthorized access!')
    end

    it 'redirects signed-in users who are not admins' do
      sign_in(user)

      get feedback_messages_path

      expect(response).to redirect_to(root_url)
    end

    it 'lists the messages for an admin, newest first, with their kinds' do
      create(:feedback_message, message: 'o' * 100, created_at: 2.days.ago)
      create(:feedback_message, kind: :feature_request, message: 'n' * 100)
      sign_in(admin)

      get feedback_messages_path

      expect(response).to have_http_status(:success)
      expect(response.body).to match(/n{100}.*o{100}/m)
      expect(response.body).to include('Bug report', 'Feature request')
    end

    it 'shows the e-mail to reply to and the author when there is one' do
      create(:feedback_message, user: user, email: user.email, message: 'h' * 100)
      sign_in(admin)

      get feedback_messages_path

      expect(response.body).to include("mailto:#{user.email}", user.name, user_path(user))
    end

    it 'shows an empty state when there is no feedback' do
      sign_in(admin)

      get feedback_messages_path

      expect(response.body).to include('No feedback yet')
    end
  end
end
