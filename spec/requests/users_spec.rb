require 'rails_helper'

RSpec.describe 'Users', type: :request do
  let(:user) { create(:user) }
  let(:other_user) { create(:user) }
  let(:category) { create(:category) }
  let(:movie) { create(:movie) }
  let!(:nomination) { create(:nomination, movie: movie, category: category, year: 2025) }

  def sign_in(user)
    post create_session_path, params: { email: user.email, password: 'password' }
  end

  describe 'GET /users' do
    context 'when not logged in' do
      it 'redirects to signin' do
        get users_path

        expect(response).to redirect_to(new_session_path)
      end
    end

    context 'when logged in' do
      before { sign_in(user) }

      it 'returns success' do
        get users_path

        expect(response).to have_http_status(:ok)
      end

      it 'shows the empty-year message when the year has no films' do
        get users_path, params: { year: 2027 }

        expect(response.body).to include('No films for 2027 yet')
        expect(response.body).to include('href="/users?year=2025"')
        expect(response.body).not_to include('No mates found')
      end
    end
  end

  describe 'GET /:year/timeline' do
    before { sign_in(user) }

    it 'shows the empty-year message when the year has no films' do
      get '/2027/timeline'

      expect(response.body).to include('No films for 2027 yet')
      expect(response.body).to include('href="/2025/timeline"')
      expect(response.body).not_to include('No reviews from your mates')
    end
  end

  describe 'GET /:year/stats' do
    before { sign_in(user) }

    it 'shows the empty-year message when the year has no films' do
      get '/2027/stats'

      expect(response.body).to include('No films for 2027 yet')
      expect(response.body).not_to include('Movies Watched:')
    end
  end

  describe 'GET /users/:id' do
    context 'when not logged in' do
      it 'redirects to signin' do
        get user_path(other_user)

        expect(response).to redirect_to(new_session_path)
      end
    end

    context 'when logged in' do
      before { sign_in(user) }

      it 'returns success' do
        get user_path(other_user)

        expect(response).to have_http_status(:ok)
        expect(response.body).to include(other_user.name)
      end
    end
  end

  describe 'POST /users' do
    let(:valid_params) do
      {
        user: {
          name: 'New User',
          email: 'newuser@example.com',
          password: 'password123',
          password_confirmation: 'password123'
        }
      }
    end

    it 'creates a new user' do
      expect do
        post users_path, params: valid_params
      end.to change(User, :count).by(1)
    end

    it 'logs in the new user' do
      post users_path, params: valid_params

      expect(session[:user_id]).to eq(User.last.id)
    end

    it 'does not create a second account for the same address in another case' do
      post users_path, params: valid_params
      post users_path, params: valid_params.deep_merge(user: { email: 'NEWUSER@EXAMPLE.COM' })

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include('has already been taken')
      expect(User.where('LOWER(email) = ?', 'newuser@example.com').count).to eq(1)
    end

    it 'reports a taken address instead of a server error when two sign-ups race' do
      racer = lambda do |user|
        User.insert_all([{ name: 'Racer', email: user.email, session_token: SecureRandom.hex(12), admin: false,
                           invite_code: SecureRandom.base58(24),
                           created_at: Time.current, updated_at: Time.current }])
      end
      User.set_callback(:create, :before, racer)

      post users_path, params: valid_params

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include('has already been taken')
    ensure
      User.skip_callback(:create, :before, racer)
    end
  end

  describe 'PATCH /users/:id' do
    before { sign_in(user) }

    it 'reports a taken address instead of a server error when a change to it races another account' do
      racer = lambda do |_user|
        User.insert_all([{ name: 'Racer', email: 'new@example.com', session_token: SecureRandom.hex(12), admin: false,
                           invite_code: SecureRandom.base58(24),
                           created_at: Time.current, updated_at: Time.current }])
      end
      User.set_callback(:update, :before, racer)

      patch user_path(user), params: { user: { name: user.name, email: 'new@example.com' } }

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include('has already been taken')
    ensure
      User.skip_callback(:update, :before, racer)
    end
  end
end
