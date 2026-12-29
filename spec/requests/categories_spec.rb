require 'rails_helper'

RSpec.describe 'Categories', type: :request do
  include ActiveSupport::Testing::TimeHelpers

  let(:category) { create(:category, :best_picture) }
  let(:movie) { create(:movie) }
  let!(:nomination) { create(:nomination, movie: movie, category: category, year: 2027) }

  describe 'GET /:year/categories' do
    it 'counts the categories left to pick before the ceremony' do
      create(:ceremony, year: 2027, ceremony_date: Date.new(2027, 3, 14))
      travel_to Time.zone.local(2027, 3, 1)

      get '/2027/categories'

      expect(response.body).to include('Category winners left to pick')
      expect(response.body).not_to include('Picking <strong>closed</strong>')
    end

    it 'says picking is closed once the ceremony is over' do
      create(:ceremony, year: 2027, ceremony_date: Date.new(2027, 3, 14))
      travel_to Time.zone.local(2027, 3, 15)

      get '/2027/categories'

      expect(response.body).to include('Picking <strong>closed</strong>')
      expect(response.body).not_to include('left to pick')
    end

    it 'keeps the poster free of a link, because the card picks the film there' do
      get '/2027/categories'

      expect(response.body).not_to include('movie-card-poster-link')
      expect(response.body.scan('class="movie-card ').size).to be > 0
    end

    it 'lists who is nominated under the film for the awards that name a person' do
      best_actor = create(:category, :best_actor)
      create(:nomination, movie: movie, category: best_actor, year: 2027, additional_info: 'Cillian Murphy')
      nomination.update!(additional_info: movie.title)

      get '/2027/categories'

      expect(response.body).to include('movie-card-nominee" title="Cillian Murphy">Cillian Murphy</p>')
      expect(response.body).not_to include("movie-card-nominee\" title=\"#{movie.title}")
    end

    it 'shows the empty-year message when the year has no films' do
      get '/2026/categories'

      expect(response.body).to include('No films for 2026 yet')
      expect(response.body).to include('href="/2027/categories"')
      expect(response.body).not_to include('No nominations available yet')
    end

    it 'counts down to the ceremony date of that edition' do
      create(:ceremony, year: 2027, ceremony_date: Date.new(2027, 3, 14))
      travel_to Time.zone.local(2027, 3, 1)

      get '/2027/categories'

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Ceremony in', '13 days', '14 Mar 2027', movie.title)
    end

    it 'says the ceremony was held for a past edition' do
      create(:ceremony, year: 2026, ceremony_date: Date.new(2026, 3, 15))
      create(:nomination, movie: movie, category: category, year: 2026)

      get '/2026/categories'

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Ceremony held on', '15 Mar 2026')
    end
  end
end
