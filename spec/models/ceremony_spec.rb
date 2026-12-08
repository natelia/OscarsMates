require 'rails_helper'

RSpec.describe Ceremony, type: :model do
  include ActiveSupport::Testing::TimeHelpers

  describe 'validations' do
    it 'is valid with a year and a ceremony date in that year' do
      ceremony = build(:ceremony, year: 2027, ceremony_date: Date.new(2027, 3, 14))

      expect(ceremony).to be_valid
    end

    it 'is invalid without a year' do
      expect(build(:ceremony, year: nil)).not_to be_valid
    end

    it 'is invalid with a duplicated year' do
      create(:ceremony, year: 2027)

      ceremony = build(:ceremony, year: 2027)

      expect(ceremony).not_to be_valid
      expect(ceremony.errors[:year]).to be_present
    end

    it 'is invalid when the ceremony date falls in another year' do
      ceremony = build(:ceremony, year: 2027, ceremony_date: Date.new(2026, 3, 14))

      expect(ceremony).not_to be_valid
      expect(ceremony.errors[:ceremony_date]).to include('must fall in the ceremony year')
    end
  end

  describe '.for' do
    it 'returns the stored ceremony for that year' do
      ceremony = create(:ceremony, year: 2027)

      expect(described_class.for(2027)).to eq(ceremony)
    end

    it 'falls back to 15 March for a year that is not in the table' do
      ceremony = described_class.for(1999)

      expect(ceremony).not_to be_persisted
      expect(ceremony.ceremony_date).to eq(Date.new(1999, 3, 15))
    end
  end

  describe 'dates' do
    let(:ceremony) do
      build(:ceremony, year: 2027, ceremony_date: Date.new(2027, 3, 14))
    end

    it 'keeps picking open until the ceremony day' do
      expect(ceremony.picking_open?(Date.new(2027, 3, 14))).to be(true)
      expect(ceremony.picking_open?(Date.new(2027, 3, 15))).to be(false)
    end

    it 'counts the days until the ceremony' do
      expect(ceremony.days_until(Date.new(2027, 3, 1))).to eq(13)
      expect(ceremony.days_until(Date.new(2027, 3, 14))).to eq(0)
    end

    it 'closes picking at midnight Warsaw time, an hour after UTC still says it is the day before' do
      travel_to Time.utc(2027, 3, 14, 23, 30) do
        expect(ceremony.picking_open?).to be(false)
        expect(ceremony.days_until).to eq(-1)
      end
    end
  end
end
