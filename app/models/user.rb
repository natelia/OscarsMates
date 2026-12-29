# Represents a user of the application.
class User < ApplicationRecord
  has_secure_password
  has_secure_token :session_token
  has_secure_token :invite_code
  has_one_attached :avatar

  before_validation :normalize_email

  AVATAR_CONTENT_TYPES = %w[image/png image/jpeg image/gif image/webp].freeze
  AVATAR_MAX_SIZE = 5.megabytes

  # User relationships
  has_many :reviews, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :favorite_movies, through: :favorites, source: :movie
  has_many :user_picks, dependent: :destroy
  # Feedback stays for the admins after the account is gone
  has_many :feedback_messages, dependent: :nullify

  # Users that the current user is following
  has_many :follows, foreign_key: :follower_id, dependent: :destroy
  has_many :following, through: :follows, source: :followed
  # Users that follow the current user
  has_many :inverse_follows, class_name: 'Follow', foreign_key: :followed_id, dependent: :destroy
  has_many :followers, through: :inverse_follows, source: :follower

  validates :name, presence: true
  validates :session_token, presence: true, uniqueness: true
  validates :invite_code, presence: true, uniqueness: true
  validates :email, presence: true,
                    format: { with: /\A\S+@\S+\z/ },
                    uniqueness: { case_sensitive: false }
  validate :acceptable_avatar

  # allow_nil keeps profile updates (blank password) valid
  validates :password, length: { minimum: 8 }, allow_nil: true

  # Control and separator characters have no place in an address, and some of
  # them are invisible: a no-break space or a zero-width space would let
  # "me@example.com " pass as a second account.
  def self.normalize_email(email)
    email.to_s.gsub(/[\p{C}\p{Z}]/, '').downcase
  end

  # Sign-in lookup: the address is compared without regard to letter case, and
  # invisible characters typed at the keyboard are ignored, as at sign-up.
  def self.authenticate(email, password)
    find_by('LOWER(email) = ?', normalize_email(email))&.authenticate(password)
  end

  def reviews_for_year(year)
    reviews.joins(movie: :nominations)
           .where(nominations: { year: year })
           .where.not(stars: nil)
           .distinct
  end

  def watched_movies_count_for_year(year)
    reviews_for_year(year).select(:movie_id).distinct.count
  end

  def initials
    name.split.map(&:first).join.upcase[0, 2]
  end

  private

  def normalize_email
    self.email = self.class.normalize_email(email)
  end

  def acceptable_avatar
    return unless avatar.attached?

    errors.add(:avatar, 'must be PNG, JPEG, GIF, or WebP') unless avatar.blob.content_type.in?(AVATAR_CONTENT_TYPES)
    errors.add(:avatar, 'must be less than 5MB') if avatar.blob.byte_size > AVATAR_MAX_SIZE
  end
end
