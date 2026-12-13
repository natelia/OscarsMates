# ReviewsController handles the creation and deletion of reviews for movies.
# It ensures that only signed-in users can create or delete reviews.
class ReviewsController < ApplicationController
  REVIEWS_PER_PAGE = 20
  REVIEW_FORM_PATH_PATTERN = %r{\A/\d{4}/movies/[^/]+/reviews/(?:new|\d+/edit)\z}

  before_action :require_year
  before_action :require_signin, except: %i[index]
  before_action :set_movie
  before_action :set_return_to_path, only: %i[new edit]

  def index
    @scope = selected_scope
    @all_reviews_count = @movie.reviews.count
    @mates_reviews_count = current_user ? @movie.reviews.where(user_id: current_user.following_ids).count : 0
    @total_reviews_count = @scope == :mates ? @mates_reviews_count : @all_reviews_count
    @total_pages = (@total_reviews_count.to_f / REVIEWS_PER_PAGE).ceil
    @page = clamped_page(@total_pages)

    scoped_reviews = MovieReviewsQuery.new(@movie, viewer: current_user, scope: @scope).results
    @reviews = scoped_reviews.limit(REVIEWS_PER_PAGE).offset((@page - 1) * REVIEWS_PER_PAGE)
  end

  def new
    @review = @movie.reviews.new
  end

  def edit
    @review = find_review
  end

  def create
    @review = @movie.reviews.new(review_params)
    @review.user = current_user
    set_watched_on_time

    if @review.save
      redirect_to return_location,
                  notice: 'Thanks for your review!'
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    @review = find_review
    @review.assign_attributes(review_params)

    # Convert blank stars to nil (keeps review for date/comment but marks as unwatched)
    @review.stars = nil if params[:review][:stars].blank?

    set_watched_on_time

    if @review.save
      notice_message = @review.stars.present? ? 'Review updated!' : 'Movie marked as Unwatched!'
      redirect_to return_location,
                  notice: notice_message
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @review = find_review
    @review&.destroy

    redirect_to return_location(fallback: movie_path(@movie, year: current_year)),
                notice: 'Movie marked as Unwatched!'
  end

  private

  def set_return_to_path
    @return_to_path = return_location(fallback: movie_path(@movie, year: current_year))
  end

  def return_location(fallback: movies_path(year: current_year))
    location = safe_internal_path(params[:return_to]) || safe_internal_referer_path
    return fallback if location.blank?
    return fallback if review_form_path?(location)

    location
  end

  def review_form_path?(location)
    REVIEW_FORM_PATH_PATTERN.match?(path_without_query(location))
  end

  def review_params
    params.expect(review: %i[comment stars watched_on])
  end

  def set_movie
    @movie = if action_name == 'index' && current_user_admin?
               Movie.find_by!(slug: params.expect(:movie_id))
             else
               Movie.for_year(current_year).find_by!(slug: params.expect(:movie_id))
             end
  end

  def selected_scope
    params[:scope] == 'mates' && current_user ? :mates : :all
  end

  def clamped_page(total_pages)
    requested = [params[:page].to_i, 1].max
    total_pages.positive? ? [requested, total_pages].min : 1
  end

  def find_review
    current_user.reviews.find_by(movie_id: @movie.id)
  end

  def set_watched_on_time
    return if @review.watched_on.blank?

    # Date field returns datetime at midnight, so set the time to current time
    watched_date = @review.watched_on.to_date
    @review.watched_on = watched_date.to_time.change(
      hour: Time.current.hour,
      min: Time.current.min,
      sec: Time.current.sec
    )
  end
end
