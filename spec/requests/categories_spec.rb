require 'rails_helper'

RSpec.describe 'Categories', type: :request do
  include ActiveSupport::Testing::TimeHelpers

  let(:category) { create(:category, :best_picture) }
  let(:movie) { create(:movie) }
  let!(:nomination) { create(:nomination, movie: movie, category: category, year: 2027) }

  describe 'GET /:year/categories' do
    it 'counts down to the ceremony date of that edition' do
      create(:ceremony, year: 2027, nominations_date: Date.new(2027, 1, 21), ceremony_date: Date.new(2027, 3, 14))
      travel_to Time.zone.local(2027, 3, 1)

      get '/2027/categories'

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Ceremony in', '13 days', '14 Mar 2027', movie.title)
    end

    it 'says the ceremony was held for a past edition' do
      create(:ceremony, year: 2026, nominations_date: Date.new(2026, 1, 22), ceremony_date: Date.new(2026, 3, 15))
      create(:nomination, movie: movie, category: category, year: 2026)

      get '/2026/categories'

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Ceremony held on', '15 Mar 2026')
    end
  end
end
