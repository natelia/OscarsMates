# One edition of the Oscars: the day the ceremony is held. Picking stays open
# until the ceremony day.
class Ceremony < ApplicationRecord
  validates :year, presence: true, uniqueness: true,
                   numericality: { only_integer: true, greater_than_or_equal_to: 1929, less_than_or_equal_to: 2100 }
  validates :ceremony_date, presence: true
  validate :ceremony_date_belongs_to_the_year

  # Editions that are not in the table fall back to 15 March, the old hardcoded date.
  def self.for(year)
    year = year.to_i
    find_by(year: year) || new(year: year, ceremony_date: Date.new(year, 3, 15))
  end

  def picking_open?(on = Time.zone.today)
    on <= ceremony_date
  end

  def days_until(on = Time.zone.today)
    (ceremony_date - on).to_i
  end

  private

  def ceremony_date_belongs_to_the_year
    return if ceremony_date.blank? || ceremony_date.year == year

    errors.add(:ceremony_date, 'must fall in the ceremony year')
  end
end
