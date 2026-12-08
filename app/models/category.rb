class Category < ApplicationRecord
  has_many :nominations, dependent: :destroy
  has_many :movies, through: :nominations
  has_many :user_picks, dependent: :destroy
  validates :name, presence: true

  # The awards that go to the film itself name no one. Every other award does:
  # the actor, the director, the song.
  FILM_AWARD_PATTERNS = [/picture/i, /feature film/i, /short film/i].freeze

  def needs_nominee?
    FILM_AWARD_PATTERNS.none? { |pattern| name.match?(pattern) }
  end

  scope :for_year, lambda { |year|
    joins(:nominations).where(nominations: { year: year }).distinct
  }
end
