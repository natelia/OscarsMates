# Represents a review of a movie by a user.
class Review < ApplicationRecord
  belongs_to :movie
  belongs_to :user

  STARS = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10].freeze

  validates :stars, inclusion: {
    in: STARS,
    message: 'must be between 1 and 10'
  }, allow_nil: true
  validate :unique_user_review_for_movie
  validates :watched_on, presence: true
  validate :watched_on_cannot_be_in_the_future

  private

  def watched_on_cannot_be_in_the_future
    return if watched_on.blank? || watched_on.to_date <= Date.current

    errors.add(:watched_on, "can't be in the future")
  end

  def unique_user_review_for_movie
    duplicate_exists = Review.where(user_id: user_id, movie_id: movie_id)
                             .where.not(id: id || 0)
                             .exists?

    errors.add(:base, 'You have already reviewed this movie') if duplicate_exists
  end
end
