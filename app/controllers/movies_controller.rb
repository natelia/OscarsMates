# MoviesController handles the CRUD operations for movies in the application.
# It allows users to view movies and admins to create, update, and delete movies.
# rubocop:disable-next Metrics/ClassLength
class MoviesController < ApplicationController
  PREVIEW_REVIEWS_LIMIT = 5
  MOVIE_TRANSIENT_PATH_PATTERNS = [
    %r{\A/\d{4}/movies/[^/]+/edit\z},
    %r{\A/\d{4}/movies/[^/]+/reviews/(?:new|\d+/edit)\z}
  ].freeze

  before_action :ensure_year_selected
  before_action :require_signin, except: %i[index show]
  before_action :require_admin, except: %i[index show]
  before_action :set_movie_by_slug, only: %i[show]
  before_action :set_movie_for_admin, only: %i[edit update destroy]
  before_action :set_movie_show_back_path, only: %i[show]
  before_action :set_movie_edit_context, only: %i[edit]

  def index
    @movies = ListMoviesQuery.new(params, current_user, current_year).results
    @categories = Category.for_year(current_year).order(:name)
    @selected_category = @categories.find_by(id: params[:category_id]) if params[:category_id].present?

    @user_reviews = []
    if current_user
      @user_reviews = UserMovieProgress.new(@movies, current_user).call
      calculate_progress
      calculate_user_stats
    end

    @all_movies_watched = if current_user
                            watched = current_user.watched_movies_count_for_year(current_year)
                            total = Movie.for_year(current_year).count
                            total.positive? && watched == total
                          else
                            false
                          end
  end

  def show
    @genres = @movie.genres.order(:name)
    @categories = @movie.categories
                        .joins(:nominations)
                        .where(nominations: { movie_id: @movie.id, year: current_year })
                        .distinct
                        .order(:name)
    reviews = MovieReviewsQuery.new(@movie, viewer: current_user).results
    @reviews_count = reviews.count
    @reviews = reviews.limit(PREVIEW_REVIEWS_LIMIT)
    set_users_specific_data if current_user
  end

  def new
    @movie = Movie.new
  end

  def edit; end

  def create
    attributes = movie_params
    @movie = Movie.new(attributes.except(:category_ids, :nomination_additional_info))
    assign_nominations(attributes)
    if @movie.save
      redirect_to movie_path(@movie, year: current_year), notice: 'Movie successfully created!'
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    attributes = movie_params
    @movie.assign_attributes(attributes.except(:category_ids, :nomination_additional_info))
    return render :edit, status: :unprocessable_content unless @movie.valid?

    ActiveRecord::Base.transaction do
      @movie.save!
      assign_nominations(attributes)
    end
    redirect_to movie_show_path_with_back_to(safe_internal_path(params[:back_to])),
                notice: 'Movie successfully updated!'
  end

  def destroy
    @movie.destroy
    redirect_to movies_path(year: current_year), status: :see_other, alert: 'Movie successfully deleted!'
  end

  private

  def ensure_year_selected
    return if current_year.present?

    redirect_to movies_path(year: default_year)
  end

  def set_movie_by_slug
    # Admins can view any movie, others can only view movies nominated in current year
    @movie = if current_user_admin?
               Movie.find_by!(slug: params.expect(:id))
             else
               Movie.for_year(current_year).find_by!(slug: params.expect(:id))
             end
  end

  def set_movie_for_admin
    @movie = Movie.find_by!(slug: params.expect(:id))
  end

  # The form always sends category_ids, even empty, so a missing key means the
  # categories were not edited and the nominations stay as they are.
  def assign_nominations(attributes)
    return unless attributes.key?(:category_ids)

    typed_info = attributes[:nomination_additional_info] || {}
    @movie.set_nominated_categories(attributes[:category_ids], year: current_year, additional_info: typed_info)
  end

  def movie_params
    params.expect(movie: [:title, :english_title, :where_to_watch, :runtime, :rating, :url, :picture_url, :trailer_url,
                          { genre_ids: [], category_ids: [], streaming_services_array: [],
                            nomination_additional_info: {} }])
  end

  def calculate_progress
    @progress = UserProgressService.new(current_user, current_year).progress if current_user
  end

  def calculate_user_stats
    return unless current_user

    ranking_service = RankingService.new(year: current_year, current_user: current_user, mode: :goals)
    user_data = ranking_service.ranked_users.find { |r| r[:user].id == current_user.id }
    @user_stats = user_data ? user_data[:stats] : nil
    @totals = ranking_service.totals
  end

  def set_users_specific_data
    @review = current_user.reviews.find_by(movie_id: @movie.id)
  end

  def set_movie_show_back_path
    @back_path = resolve_movie_back_path(fallback: movies_path(year: current_year))
  end

  def set_movie_edit_context
    @back_to = safe_internal_path(params[:back_to])
    @show_path = movie_show_path_with_back_to(@back_to)
  end

  def resolve_movie_back_path(fallback:)
    location = safe_internal_path(params[:back_to]) || safe_internal_referer_path
    return fallback if location.blank?
    return fallback if transient_movie_path?(location)

    location
  end

  def transient_movie_path?(location)
    path = path_without_query(location)

    MOVIE_TRANSIENT_PATH_PATTERNS.any? { |pattern| pattern.match?(path) }
  end

  def movie_show_path_with_back_to(back_to)
    options = { year: current_year }
    options[:back_to] = back_to if back_to.present?
    movie_path(@movie, options)
  end
end
