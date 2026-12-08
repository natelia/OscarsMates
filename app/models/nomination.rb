class Nomination < ApplicationRecord
  belongs_to :movie
  belongs_to :category

  validates :year, presence: true,
                   numericality: { only_integer: true,
                                   greater_than_or_equal_to: 1929,
                                   less_than_or_equal_to: 2100 }

  scope :for_year, ->(year) { where(year: year) }

  # Additional information on the nomination, shown under the film title:
  # "Cillian Murphy", "Brazil". Nothing when blank or when it only repeats the
  # film title, which older rows do for the awards that go to the film itself.
  def nominee
    return nil if name.blank? || [movie.title, movie.english_title].any? { |title| title.casecmp?(name.strip) }

    name.strip
  end

  def self.available_years
    distinct.order(year: :desc).pluck(:year)
  end
end
