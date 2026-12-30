require 'rails_helper'

RSpec.describe 'Invites', type: :request do
  let!(:inviter) { create(:user, name: 'Natalia') }
  let(:user) { create(:user) }

  def sign_in(user)
    post create_session_path, params: { email: user.email, password: 'password' }
  end

  def signup_params(email)
    { user: { name: 'Friend', email: email, password: 'password', password_confirmation: 'password' } }
  end

  describe 'GET /signup' do
    it 'names the inviter and keeps the code in the form' do
      get signup_path, params: { invite: inviter.invite_code }

      expect(response).to have_http_status(:ok)
      banner = %(You're joining on <strong class="text-slate-900">Natalia</strong>'s invitation.)
      expect(response.body).to include(banner)
      expect(response.body).to include(%(name="invite_code" value="#{inviter.invite_code}"))
      expect(response.body).to include('avatar-component')
    end

    it 'shows a plain sign-up form without a valid code' do
      get signup_path, params: { invite: 'no-such-code' }

      expect(response.body).not_to include('invitation', 'invite_code', 'avatar-component')
    end

    it 'sends a signed-in visitor to the inviter instead' do
      sign_in(user)

      get signup_path, params: { invite: inviter.invite_code }

      expect(response).to redirect_to(user_path(inviter))
      expect(flash[:notice]).to eq('Natalia invited you. Follow them to become mates.')
    end

    it 'tells a signed-in visitor they already follow the inviter' do
      Follow.create!(follower: user, followed: inviter)
      sign_in(user)

      get signup_path, params: { invite: inviter.invite_code }

      expect(response).to redirect_to(user_path(inviter))
      expect(flash[:notice]).to eq('You already follow Natalia.')
    end

    it 'sends the inviter home when they open their own link' do
      sign_in(inviter)

      get signup_path, params: { invite: inviter.invite_code }

      expect(response).to redirect_to(root_path)
    end
  end

  describe 'POST /users' do
    it 'makes the new account and the inviter follow each other' do
      expect do
        post users_path, params: signup_params('friend@example.com').merge(invite_code: inviter.invite_code)
      end.to change(User, :count).by(1)

      friend = User.find_by!(email: 'friend@example.com')
      expect(friend.following).to include(inviter)
      expect(inviter.following).to include(friend)
      expect(flash[:notice]).to eq('Thanks for signing up! You and Natalia follow each other now.')
    end

    it 'signs up without follows when the code is unknown' do
      expect do
        post users_path, params: signup_params('friend@example.com').merge(invite_code: 'no-such-code')
      end.not_to change(Follow, :count)

      expect(flash[:notice]).to eq('Thanks for signing up!')
    end

    it 'keeps the invitation when the form comes back with errors' do
      post users_path, params: signup_params('friend@example.com')
                               .deep_merge(user: { password_confirmation: 'other' })
                               .merge(invite_code: inviter.invite_code)

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include('invitation', %(name="invite_code" value="#{inviter.invite_code}"))
    end
  end

  describe 'GET /users/:id' do
    it 'shows the invite link to its owner' do
      sign_in(inviter)

      get user_path(inviter)

      expect(response.body).to include(%(value="http://www.example.com/signup?invite=#{inviter.invite_code}"))
      expect(response.body).to include('id="invite-mates"')
    end

    it 'hides the invite link from everyone else' do
      sign_in(user)

      get user_path(inviter)

      expect(response.body).not_to include(inviter.invite_code)
      expect(response.body).not_to include('Invite mates')
    end
  end
end
