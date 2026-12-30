require 'rails_helper'

RSpec.describe 'Reviews', type: :request do
  let(:user) { create(:user) }
  let(:category) { create(:category) }
  let(:movie) { create(:movie) }
  let!(:nomination) { create(:nomination, movie: movie, category: category, year: 2025) }

  def sign_in(user)
    post create_session_path, params: { email: user.email, password: 'password' }
  end

  describe 'GET /:year/movies/:movie_id/reviews/new' do
    before { sign_in(user) }

    it 'renders the whole page for a browser' do
      get "/2025/movies/#{movie.slug}/reviews/new"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('new-review', 'Mark as Watched')
    end

    it 'renders only the overlay content for the rating frame' do
      get "/2025/movies/#{movie.slug}/reviews/new", headers: { 'Turbo-Frame' => 'rating_modal' }

      expect(response.body).to include('<turbo-frame id="rating_modal">', 'Mark as watched', 'Mark as Watched')
      expect(response.body).not_to include('new-review')
    end
  end

  describe 'GET /:year/movies/:movie_id/reviews/:id/edit' do
    let!(:review) { create(:review, user: user, movie: movie, stars: 8) }

    before { sign_in(user) }

    it 'renders the whole page for a browser' do
      get "/2025/movies/#{movie.slug}/reviews/#{review.id}/edit"

      expect(response.body).to include('new-review', 'Update', 'Unwatch!')
    end

    it 'renders the overlay content with the rating and Unwatch for the rating frame' do
      get "/2025/movies/#{movie.slug}/reviews/#{review.id}/edit", headers: { 'Turbo-Frame' => 'rating_modal' }

      expect(response.body).to include('<turbo-frame id="rating_modal">', 'Your rating', 'Update', 'Unwatch!')
      expect(response.body).not_to include('new-review')
    end
  end

  describe 'POST /:year/movies/:movie_id/reviews' do
    let(:valid_params) do
      {
        review: {
          stars: 8,
          watched_on: Time.current
        }
      }
    end

    context 'when not logged in' do
      it 'redirects to signin' do
        post "/2025/movies/#{movie.slug}/reviews", params: valid_params

        expect(response).to redirect_to(new_session_path)
      end
    end

    context 'when logged in' do
      before { sign_in(user) }

      it 'creates a new review' do
        expect do
          post "/2025/movies/#{movie.slug}/reviews", params: valid_params
        end.to change(Review, :count).by(1)
      end

      it 'redirects to the movie' do
        post "/2025/movies/#{movie.slug}/reviews", params: valid_params

        expect(response).to have_http_status(:redirect)
      end

      it 'redirects to return_to when provided' do
        post "/2025/movies/#{movie.slug}/reviews", params: valid_params.merge(return_to: '/2025/timeline')

        expect(response).to redirect_to('/2025/timeline')
      end

      it 'ignores unsafe return_to values' do
        post "/2025/movies/#{movie.slug}/reviews", params: valid_params.merge(return_to: '//evil.example')

        expect(response).to redirect_to(movies_path(year: 2025))
      end
    end
  end

  describe 'saving from the rating overlay' do
    let(:frame_headers) { { 'Turbo-Frame' => 'rating_modal' } }

    context 'when the date is in the future' do
      let(:params) do
        { return_to: '/2025/movies', review: { stars: 8, watched_on: 1.day.from_now } }
      end

      it 'answers the frame with the form and the error' do
        sign_in(user)

        post "/2025/movies/#{movie.slug}/reviews", params: params, headers: frame_headers

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.body).to include('<turbo-frame id="rating_modal">', 'Watched on can&#39;t be in the future')
      end

      it 'answers a browser with the page and the error' do
        sign_in(user)

        post "/2025/movies/#{movie.slug}/reviews", params: params

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.body).to include('new-review', 'Watched on can&#39;t be in the future')
      end
    end

    it 'closes the overlay and refreshes the page in place after a save' do
      sign_in(user)

      post "/2025/movies/#{movie.slug}/reviews",
           params: { return_to: '/2025/movies', review: { stars: 8, watched_on: Time.current } },
           headers: frame_headers

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('<turbo-frame id="rating_modal">', 'data-saved')
      expect(flash[:notice]).to eq('Thanks for your review!')

      get '/2025/movies'

      expect(response.body).to include('Thanks for your review!')
      expect(Review.last.user).to eq(user)
    end

    it 'does the same after an update' do
      review = create(:review, user: user, movie: movie, stars: 8)
      sign_in(user)

      patch "/2025/movies/#{movie.slug}/reviews/#{review.id}",
            params: { return_to: '/2025/movies', review: { stars: 9, watched_on: Time.current } },
            headers: frame_headers

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('<turbo-frame id="rating_modal">', 'data-saved')
      expect(flash[:notice]).to eq('Review updated!')

      get '/2025/movies'

      expect(response.body).to include('Review updated!')
      expect(review.reload.stars).to eq(9)
    end
  end

  describe 'DELETE /:year/movies/:movie_id/reviews/:id' do
    let!(:review) { create(:review, user: user, movie: movie) }

    context 'when logged in as review owner' do
      before { sign_in(user) }

      it 'deletes the review' do
        expect do
          delete "/2025/movies/#{movie.slug}/reviews/#{review.id}"
        end.to change(Review, :count).by(-1)
      end
    end
  end

  describe 'PATCH /:year/movies/:movie_id/reviews/:id' do
    let!(:review) { create(:review, user: user, movie: movie, stars: 8, comment: 'Great movie!') }

    context 'when logged in as review owner' do
      before { sign_in(user) }

      it 'removes the rating while preserving comment' do
        patch "/2025/movies/#{movie.slug}/reviews/#{review.id}", params: {
          review: { stars: '', comment: 'Great movie!' }
        }

        review.reload
        expect(review.stars).to be_nil
        expect(review.comment).to eq('Great movie!')
      end

      it 'marks movie as unwatched when rating is removed' do
        patch "/2025/movies/#{movie.slug}/reviews/#{review.id}", params: {
          review: { stars: '', comment: 'Changed my mind' }
        }

        expect(response).to redirect_to(movies_path(year: 2025))
        expect(flash[:notice]).to include('Unwatched')
      end
    end
  end
end
