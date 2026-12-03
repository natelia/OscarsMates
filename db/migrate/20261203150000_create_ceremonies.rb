class CreateCeremonies < ActiveRecord::Migration[8.1]
  # Dates published by the Academy on oscars.org. The migration carries them so
  # production gets the rows without a separate seed run.
  KNOWN_DATES = {
    2024 => [Date.new(2024, 1, 23), Date.new(2024, 3, 10)],
    2025 => [Date.new(2025, 1, 23), Date.new(2025, 3, 2)],
    2026 => [Date.new(2026, 1, 22), Date.new(2026, 3, 15)],
    2027 => [Date.new(2027, 1, 21), Date.new(2027, 3, 14)]
  }.freeze

  # A local model keeps the migration independent of app/models/ceremony.rb.
  class MigrationCeremony < ActiveRecord::Base
    self.table_name = 'ceremonies'
  end

  def up
    create_table :ceremonies do |t|
      t.integer :year, null: false
      t.date :nominations_date
      t.date :ceremony_date, null: false

      t.timestamps
    end
    add_index :ceremonies, :year, unique: true

    now = Time.current
    KNOWN_DATES.each do |year, (nominations_date, ceremony_date)|
      MigrationCeremony.create!(year: year, nominations_date: nominations_date, ceremony_date: ceremony_date,
                               created_at: now, updated_at: now)
    end
  end

  def down
    drop_table :ceremonies
  end
end
