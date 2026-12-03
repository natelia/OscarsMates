# One edition of the Oscars: when the nominations are announced and when the
# ceremony is held. Picking stays open until the ceremony day.
class Ceremony < ApplicationRecord
  validates :year, presence: true, uniqueness: true,
                   numericality: { only_integer: true, greater_than_or_equal_to: 1929, less_than_or_equal_to: 2100 }
  validates :ceremony_date, presence: true
  validate :ceremony_date_belongs_to_the_year
  validate :nominations_date_precedes_ceremony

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

  def nominations_announced?(on = Time.zone.today)
    nominations_date.nil? || on >= nominations_date
  end

  private

  def ceremony_date_belongs_to_the_year
    return if ceremony_date.blank? || ceremony_date.year == year

    errors.add(:ceremony_date, 'must fall in the ceremony year')
  end

  def nominations_date_precedes_ceremony
    return if nominations_date.blank? || ceremony_date.blank? || nominations_date <= ceremony_date

    errors.add(:nominations_date, 'must be on or before the ceremony date')
  end
end
