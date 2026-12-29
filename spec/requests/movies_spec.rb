require 'rails_helper'

RSpec.describe 'Movies', type: :request do
  let(:user) { create(:user) }
  let(:admin) { create(:user, :admin) }
  let(:category) { create(:category) }
  let(:movie) { create(:movie) }
  let!(:nomination) { create(:nomination, movie: movie, category: category, year: 2025) }

  def sign_in(user)
    post create_session_path, params: { email: user.email, password: 'password' }
  end

  describe 'GET /:year/movies' do
    it 'points the menu to the latest year with films when the year has none' do
      get '/2027/movies'

      expect(response.body).to include('href="/2025/categories"', 'href="/2025/timeline"', 'href="/users?year=2025"')
    end

    it 'keeps the menu on the year when it has films' do
      get '/2025/movies'

      expect(response.body).to include('href="/2025/categories"', 'href="/2025/timeline"', 'href="/users?year=2025"')
    end

    it 'returns success when year is specified' do
      get '/2025/movies'

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(movie.title)
    end

    it 'makes every poster a link to the film' do
      get '/2025/movies'

      posters = response.body.scan('movie-card-poster-link').size
      expect(posters).to be > 0
      expect(posters).to eq(response.body.scan('class="movie-card ').size)
    end

    it 'shows the nominations count when sorting by most nominated' do
      get '/2025/movies', params: { sort_by: 'most_nominated' }

      expect(response.body).to include('nomination')
    end

    it 'no longer routes to the controllers that never existed' do
      get '/nominations'
      expect(response).to have_http_status(:not_found)

      get '/genres'
      expect(response).to have_http_status(:not_found)
    end

    context 'when user is logged in' do
      before { sign_in(user) }

      it 'shows movies list' do
        get '/2025/movies'

        expect(response).to have_http_status(:ok)
      end

      it 'does not congratulate when the year has no movies' do
        get '/2027/movies'

        expect(response.body).not_to include('Congratulations')
      end

      it 'hides the filters, the search and the sorting when the year has no movies' do
        get '/2027/movies'

        expect(response.body).not_to include('Search movies')
        expect(response.body).not_to include('Unwatched')
        expect(response.body).not_to include('All Categories')
        expect(response.body).not_to include('0 left')
      end

      it 'points to the latest year that has films' do
        get '/2027/movies', params: { filter_by: 'unwatched' }

        expect(response.body).to include('No films for 2027 yet')
        expect(response.body).to include('Browse 2025')
        expect(response.body).not_to include("You've watched everything")
        expect(response.body).not_to include('Clear Filters')
      end

      it 'keeps the toolbar when a search finds nothing in a year with movies' do
        get '/2025/movies', params: { query: 'no such film' }

        expect(response.body).to include('Search movies')
        expect(response.body).to include('No results for')
      end

      it 'opens the rating overlay from the Watched button instead of a page' do
        get '/2025/movies'

        expect(response.body).to include('id="rating-modal"', '<turbo-frame id="rating_modal">')
        expect(response.body).to include('data-hs-overlay="#rating-modal" data-turbo-frame="rating_modal"')
      end

      it 'does not congratulate while a movie of the year is unwatched' do
        get '/2025/movies'

        expect(response.body).not_to include('Congratulations')
      end

      it 'congratulates when every movie of the year is watched' do
        create(:review, user: user, movie: movie, stars: 9)

        get '/2025/movies'

        expect(response.body).to include('Congratulations')
      end
    end
  end

  describe 'GET /:year/movies/:id' do
    it 'returns success' do
      get "/2025/movies/#{movie.slug}"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(movie.title)
    end

    it 'shows the trailer as a pill with the service name' do
      movie.update!(trailer_url: 'https://www.youtube.com/watch?v=abc')

      get "/2025/movies/#{movie.slug}"

      text = response.body.squish

      expect(text).to include('<i data-lucide="play" class="w-4 h-4"></i> YouTube')
      expect(text).to include('href="https://www.youtube.com/watch?v=abc"')
    end

    it 'shows no trailer pill without a trailer' do
      get "/2025/movies/#{movie.slug}"

      expect(response.body).not_to include('Trailer:')
    end

    it 'uses back_to param for the details back button' do
      get "/2025/movies/#{movie.slug}", params: { back_to: '/2025/timeline' }, headers: {
        'HTTP_REFERER' => "http://www.example.com/2025/movies/#{movie.slug}/edit"
      }

      expect(response.body).to include('href="/2025/timeline"')
    end

    it 'ignores transient referer pages for the details back button' do
      get "/2025/movies/#{movie.slug}", headers: {
        'HTTP_REFERER' => "http://www.example.com/2025/movies/#{movie.slug}/edit"
      }

      expect(response.body).to include("href=\"#{movies_path(year: 2025)}\"")
    end

    it 'shows 3 reviews by default and hides the rest behind Show all, placing followed mates first' do
      mate = create(:user, name: 'Close Mate')
      Follow.create!(follower: user, followed: mate)
      create(:review, movie: movie, user: mate, watched_on: 10.days.ago)
      4.times { |i| create(:review, movie: movie, user: create(:user), watched_on: (i + 1).days.ago) }
      sign_in(user)

      get "/2025/movies/#{movie.slug}"

      visible_part, hidden_part = response.body.split('id="watched-by-more-0"', 2)
      expect(visible_part.scan('profile-movie-item review-item').size).to eq(3)
      expect(visible_part).to include('Close Mate', 'Show 2 more')
      expect(hidden_part.scan('profile-movie-item review-item').size).to eq(2)
      expect(response.body).to include('data-hs-collapse="#watched-by-more-0"')
      expect(response.body).not_to include('Show less')
    end

    it 'omits Show more when there are 3 or fewer reviews' do
      3.times { create(:review, movie: movie, user: create(:user)) }

      get "/2025/movies/#{movie.slug}"

      expect(response.body.scan('profile-movie-item review-item').size).to eq(3)
      expect(response.body).not_to include('Show more')
    end
  end

  describe 'GET /:year/movies/new' do
    context 'when not logged in' do
      it 'redirects to signin' do
        get '/2025/movies/new'

        expect(response).to redirect_to(new_session_path)
      end
    end

    context 'when logged in as non-admin' do
      before { sign_in(user) }

      it 'redirects with unauthorized message' do
        get '/2025/movies/new'

        expect(response).to redirect_to(root_path)
      end
    end

    context 'when logged in as admin' do
      before { sign_in(admin) }

      it 'returns success' do
        get '/2025/movies/new'

        expect(response).to have_http_status(:ok)
      end
    end
  end

  describe 'POST /:year/movies' do
    let(:valid_params) do
      {
        movie: {
          title: 'New Movie',
          english_title: 'New Movie EN',
          where_to_watch: 'Cinema',
          runtime: 120,
          rating: 8,
          url: 'http://example.com',
          picture_url: 'http://example.com/pic.jpg'
        }
      }
    end

    context 'when logged in as admin' do
      before { sign_in(admin) }

      it 'creates a new movie' do
        expect do
          post '/2025/movies', params: valid_params
        end.to change(Movie, :count).by(1)
      end

      it 'redirects to the new movie' do
        post '/2025/movies', params: valid_params

        expect(response).to have_http_status(:redirect)
      end

      it 'nominates the new movie in the selected year' do
        other_category = create(:category)
        ticked = [category.id.to_s, other_category.id.to_s, '']

        post '/2027/movies', params: valid_params.deep_merge(movie: { category_ids: ticked })

        created = Movie.find_by!(title: 'New Movie')
        expect(created.nominations.order(:category_id).pluck(:category_id, :year))
          .to contain_exactly([category.id, 2027], [other_category.id, 2027])
      end

      it 'nominates the new movie when the form sends an empty info field for every category' do
        post '/2027/movies', params: valid_params.deep_merge(
          movie: { category_ids: [category.id.to_s, ''], nomination_additional_info: { category.id => [''] } }
        )

        expect(Movie.find_by!(title: 'New Movie').nominations.pluck(:category_id, :year)).to eq([[category.id, 2027]])
      end

      it 'keeps the ticked categories and the typed additional info when the film is invalid' do
        info = { category.id => ['Sean Penn', 'Benicio del Toro'] }

        post '/2027/movies', params: valid_params.deep_merge(
          movie: { where_to_watch: '', category_ids: [category.id.to_s, ''], nomination_additional_info: info }
        )

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.body).to include('value="Sean Penn"', 'value="Benicio del Toro"')
      end

      it 'stores the trailer link' do
        post '/2027/movies', params: valid_params.deep_merge(
          movie: { trailer_url: 'https://vimeo.com/12345' }
        )

        expect(Movie.find_by!(title: 'New Movie').trailer_url).to eq('https://vimeo.com/12345')
      end

      it 'stores the typed additional info' do
        info = { category.id => 'Cillian Murphy' }
        post '/2027/movies', params: valid_params.deep_merge(
          movie: { category_ids: [category.id.to_s, ''], nomination_additional_info: info }
        )

        expect(Movie.find_by!(title: 'New Movie').nominations.pluck(:additional_info)).to eq(['Cillian Murphy'])
      end

      it 'stores two typed values as two nominations' do
        info = { category.id => ['Sean Penn', 'Benicio del Toro'] }
        post '/2027/movies', params: valid_params.deep_merge(
          movie: { category_ids: [category.id.to_s, ''], nomination_additional_info: info }
        )

        expect(Movie.find_by!(title: 'New Movie').nominations.pluck(:additional_info))
          .to contain_exactly('Sean Penn', 'Benicio del Toro')
      end
    end
  end

  describe 'PATCH /:year/movies/:id' do
    before { sign_in(admin) }

    it 'redirects back to movie details with preserved back_to context' do
      patch "/2025/movies/#{movie.slug}", params: {
        movie: { runtime: movie.runtime + 1 },
        back_to: '/2025/timeline'
      }

      expect(response).to redirect_to(movie_path(movie, year: 2025, back_to: '/2025/timeline'))
    end

    it 'ignores unsafe back_to values' do
      patch "/2025/movies/#{movie.slug}", params: {
        movie: { runtime: movie.runtime + 1 },
        back_to: '//evil.example'
      }

      expect(response).to redirect_to(movie_path(movie, year: 2025))
    end

    it 'nominates a newly ticked category in the selected year and keeps the year of a nomination that stays' do
      other_category = create(:category)
      ticked = [category.id.to_s, other_category.id.to_s, '']

      patch "/2027/movies/#{movie.slug}", params: { movie: { category_ids: ticked } }

      expect(movie.nominations.reload.order(:category_id).pluck(:category_id, :year))
        .to contain_exactly([category.id, 2025], [other_category.id, 2027])
    end

    it 'changes the additional info of a nomination that stays' do
      info = { category.id => 'Cillian Murphy' }

      patch "/2027/movies/#{movie.slug}",
            params: { movie: { category_ids: [category.id.to_s, ''], nomination_additional_info: info } }

      expect(movie.nominations.reload.pluck(:additional_info, :year)).to eq([['Cillian Murphy', 2025]])
    end

    it 'removes the nomination of an unticked category' do
      patch "/2027/movies/#{movie.slug}", params: { movie: { category_ids: [''] } }

      expect(movie.nominations.reload).to be_empty
    end

    it 'leaves the nominations alone when the request has no category_ids' do
      patch "/2027/movies/#{movie.slug}", params: { movie: { runtime: movie.runtime + 1 } }

      expect(movie.nominations.reload.pluck(:year)).to contain_exactly(2025)
    end
  end
end
