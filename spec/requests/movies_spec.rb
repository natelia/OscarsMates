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
        best_picture = create(:category, :best_picture)
        best_director = create(:category, :best_director)
        ticked = [best_picture.id.to_s, best_director.id.to_s, '']

        post '/2027/movies', params: valid_params.deep_merge(
          movie: { category_ids: ticked, nomination_names: { best_director.id => ['Brady Corbet'] } }
        )

        created = Movie.find_by!(title: 'New Movie')
        expect(created.nominations.order(:category_id).pluck(:category_id, :year, :name))
          .to contain_exactly([best_director.id, 2027, 'Brady Corbet'], [best_picture.id, 2027, nil])
      end

      it 'refuses a nomination for an award that names a person when nobody is typed' do
        best_actor = create(:category, :best_actor)

        expect do
          post '/2027/movies', params: valid_params.deep_merge(movie: { category_ids: [best_actor.id.to_s, ''] })
        end.not_to change(Movie, :count)
        expect(response).to have_http_status(:unprocessable_content)
        expect(response.body).to include('Best Actor: type who is nominated')
      end

      it 'writes one nomination per typed line' do
        best_actor = create(:category, :best_actor)

        names = { best_actor.id => ["Sean Penn\nBenicio del Toro"] }

        post '/2027/movies', params: valid_params.deep_merge(
          movie: { category_ids: [best_actor.id.to_s, ''], nomination_names: names }
        )

        expect(Movie.find_by!(title: 'New Movie').nominations.pluck(:name)).to contain_exactly('Sean Penn',
                                                                                               'Benicio del Toro')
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
      best_director = create(:category, :best_director)
      ticked = [category.id.to_s, best_director.id.to_s, '']
      names = { best_director.id => ['Brady Corbet'] }

      patch "/2027/movies/#{movie.slug}", params: { movie: { category_ids: ticked, nomination_names: names } }

      expect(movie.nominations.reload.order(:category_id).pluck(:category_id, :year))
        .to contain_exactly([category.id, 2025], [best_director.id, 2027])
    end

    it 'renames the nominee of a nomination that stays' do
      names = { category.id => ['Cillian Murphy'] }

      patch "/2027/movies/#{movie.slug}",
            params: { movie: { category_ids: [category.id.to_s, ''], nomination_names: names } }

      expect(movie.nominations.reload.pluck(:name, :year)).to eq([['Cillian Murphy', 2025]])
    end

    it 'refuses a new nomination without a name and leaves the movie as it was' do
      best_actor = create(:category, :best_actor)

      patch "/2027/movies/#{movie.slug}",
            params: { movie: { title: 'Changed Title', category_ids: [best_actor.id.to_s, ''] } }

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include('Best Actor: type who is nominated')
      expect(movie.reload.title).not_to eq('Changed Title')
      expect(movie.nominations.count).to eq(1)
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
