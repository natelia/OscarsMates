class Nomination < ApplicationRecord
  belongs_to :movie
  belongs_to :category

  validates :year, presence: true,
                   numericality: { only_integer: true,
                                   greater_than_or_equal_to: 1929,
                                   less_than_or_equal_to: 2100 }

  scope :for_year, ->(year) { where(year: year) }

  # Who or what is nominated when the award names a person: "Cillian Murphy".
  # Nothing for an award that goes to the film itself, whatever older rows hold
  # there: a copy of the film title, or the country for the international award.
  def nominee
    return nil unless category.needs_nominee?
    return nil if name.blank? || [movie.title, movie.english_title].any? { |title| title.casecmp?(name.strip) }

    name.strip
  end

  def self.available_years
    distinct.order(year: :desc).pluck(:year)
  end
end
