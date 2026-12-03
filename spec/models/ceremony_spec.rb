require 'rails_helper'

RSpec.describe Ceremony, type: :model do
  describe 'validations' do
    it 'is valid with a year, a nominations date and a ceremony date in that year' do
      ceremony = build(:ceremony, year: 2027, nominations_date: Date.new(2027, 1, 21),
                                  ceremony_date: Date.new(2027, 3, 14))

      expect(ceremony).to be_valid
    end

    it 'is valid without a nominations date' do
      expect(build(:ceremony, nominations_date: nil)).to be_valid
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

    it 'is invalid when nominations are announced after the ceremony' do
      ceremony = build(:ceremony, year: 2030, nominations_date: Date.new(2030, 4, 1),
                                  ceremony_date: Date.new(2030, 3, 15))

      expect(ceremony).not_to be_valid
      expect(ceremony.errors[:nominations_date]).to include('must be on or before the ceremony date')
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
      build(:ceremony, year: 2027, nominations_date: Date.new(2027, 1, 21), ceremony_date: Date.new(2027, 3, 14))
    end

    it 'keeps picking open until the ceremony day' do
      expect(ceremony.picking_open?(Date.new(2027, 3, 14))).to be(true)
      expect(ceremony.picking_open?(Date.new(2027, 3, 15))).to be(false)
    end

    it 'counts the days until the ceremony' do
      expect(ceremony.days_until(Date.new(2027, 3, 1))).to eq(13)
      expect(ceremony.days_until(Date.new(2027, 3, 14))).to eq(0)
    end

    it 'knows when the nominations are announced' do
      expect(ceremony.nominations_announced?(Date.new(2027, 1, 20))).to be(false)
      expect(ceremony.nominations_announced?(Date.new(2027, 1, 21))).to be(true)
    end
  end
end
