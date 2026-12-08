# ApplicationController is the base class for all controllers in the application.
class ApplicationController < ActionController::Base
  before_action :set_current_year

  helper_method :current_year, :available_years, :default_year, :empty_year?, :latest_year_with_films

  private

  def set_current_year
    @current_year = params[:year]&.to_i if params[:year].present?
    # Store in session for persistence across non-year-scoped pages
    session[:selected_year] = @current_year if @current_year.present?
    # Use session year as fallback
    @current_year ||= session[:selected_year]&.to_i if session[:selected_year].present?
  end

  attr_reader :current_year

  def default_year
    @default_year ||= Nomination.available_years.first || 2025
  end

  def available_years
    @available_years ||= Nomination.available_years
  end

  # A year can be opened by address before any of its films are added.
  def empty_year?
    return @empty_year if defined?(@empty_year)

    @empty_year = Movie.for_year(current_year || default_year).none?
  end

  def latest_year_with_films
    available_years.first
  end

  def require_year
    return if current_year.present?

    redirect_to movies_path(year: default_year), alert: 'Please select a year first'
  end

  def require_signin
    return if current_user

    session[:intended_url] = request.url
    redirect_to new_session_url, alert: 'Please sign in first!'
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) || user_from_remember_cookie
  end

  helper_method :current_user

  def user_from_remember_cookie
    id, token = cookies.signed[:remember_me].to_s.split(':')
    return if id.blank?

    user = User.find_by(id: id)
    user if user&.session_token == token
  end

  def current_user?(user)
    current_user == user
  end

  helper_method :current_user?

  def require_admin
    return if current_user_admin?

    redirect_to root_url, alert: 'Unauthorized access!'
  end

  def current_user_admin?
    # Safe navigation prevents NoMethodError when current_user is nil
    current_user&.admin?
  end

  helper_method :current_user_admin?

  def safe_internal_path(location)
    return if location.blank?

    parsed = URI.parse(location)
    return if parsed.scheme.present? || parsed.host.present?

    path = parsed.path.presence || '/'
    return unless path.start_with?('/') && !path.start_with?('//')

    [
      path,
      parsed.query.present? ? "?#{parsed.query}" : nil,
      parsed.fragment.present? ? "##{parsed.fragment}" : nil
    ].compact.join
  rescue URI::InvalidURIError
    nil
  end

  def safe_internal_referer_path
    return if request.referer.blank?
    return unless request.referer.start_with?(request.base_url)

    safe_internal_path(request.referer.delete_prefix(request.base_url))
  end

  def path_without_query(location)
    location.to_s.split(/[?#]/).first
  end
end
