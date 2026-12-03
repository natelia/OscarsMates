require 'rails_helper'

RSpec.describe 'UserPicks', type: :request do
  include ActiveSupport::Testing::TimeHelpers

  let(:user) { create(:user) }
  let(:category) { create(:category) }
  let(:movie) { create(:movie) }
  let!(:nomination) { create(:nomination, movie: movie, category: category, year: 2027) }

  before do
    create(:ceremony, year: 2027, nominations_date: Date.new(2027, 1, 21), ceremony_date: Date.new(2027, 3, 14))
    travel_to Time.zone.local(2027, 2, 1)
  end

  def sign_in(user)
    post create_session_path, params: { email: user.email, password: 'password' }
  end

  describe 'POST /:year/user_picks' do
    it 'stores a pick while picking is open' do
      sign_in(user)

      expect do
        post '/2027/user_picks', params: { category_id: category.id, movie_id: movie.id }
      end.to change(UserPick, :count).by(1)

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include('success' => true, 'movie_title' => movie.title)
    end

    it 'closes picking the day after the ceremony' do
      travel_to Time.zone.local(2027, 3, 15)
      sign_in(user)

      expect do
        post '/2027/user_picks', params: { category_id: category.id, movie_id: movie.id }
      end.not_to change(UserPick, :count)

      expect(response).to have_http_status(:forbidden)
      expect(response.parsed_body).to include('success' => false)
    end

    it 'rejects a movie that is not nominated in that category' do
      sign_in(user)
      other_movie = create(:movie)

      post '/2027/user_picks', params: { category_id: category.id, movie_id: other_movie.id }

      expect(response).to have_http_status(:unprocessable_content)
      expect(UserPick.count).to be_zero
    end

    it 'refuses visitors' do
      post '/2027/user_picks', params: { category_id: category.id, movie_id: movie.id }

      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe 'DELETE /:year/user_picks/:id' do
    it 'removes the pick' do
      user.user_picks.create!(category: category, movie: movie, year: 2027)
      sign_in(user)

      expect do
        delete "/2027/user_picks/#{category.id}"
      end.to change(UserPick, :count).by(-1)

      expect(response).to have_http_status(:ok)
    end
  end
end
