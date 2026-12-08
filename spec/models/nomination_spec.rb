require 'rails_helper'

RSpec.describe Nomination, type: :model do
  describe 'validations' do
    it 'is valid with valid attributes' do
      nomination = build(:nomination)
      expect(nomination).to be_valid
    end

    it 'is invalid without a year' do
      nomination = build(:nomination, year: nil)
      expect(nomination).not_to be_valid
    end

    it 'is invalid with year before 1929' do
      nomination = build(:nomination, year: 1928)
      expect(nomination).not_to be_valid
    end

    it 'is invalid with year after 2100' do
      nomination = build(:nomination, year: 2101)
      expect(nomination).not_to be_valid
    end

    it 'is invalid with non-integer year' do
      nomination = build(:nomination, year: 2025.5)
      expect(nomination).not_to be_valid
    end
  end

  describe '#nominee' do
    it 'is the typed name' do
      expect(build(:nomination, name: 'Cillian Murphy').nominee).to eq('Cillian Murphy')
    end

    it 'is nothing when the award goes to the film itself, whatever the row holds' do
      movie = build(:movie, title: 'Anora', english_title: 'Anora')
      international = build(:category, name: 'Best International Feature Film')

      expect(build(:nomination, movie: movie, category: international, name: 'Brazil').nominee).to be_nil
      expect(build(:nomination, movie: movie, name: 'anora').nominee).to be_nil
    end

    it 'is nothing when the name is blank' do
      expect(build(:nomination, name: nil).nominee).to be_nil
      expect(build(:nomination, name: ' ').nominee).to be_nil
    end
  end

  describe 'associations' do
    it 'belongs to movie' do
      expect(described_class.reflect_on_association(:movie).macro).to eq(:belongs_to)
    end

    it 'belongs to category' do
      expect(described_class.reflect_on_association(:category).macro).to eq(:belongs_to)
    end
  end

  describe '.available_years' do
    before do
      movie = create(:movie)
      category = create(:category)
      create(:nomination, movie: movie, category: category, year: 2025)
      create(:nomination, movie: movie, category: category, year: 2024)
      create(:nomination, movie: movie, category: category, year: 2023)
    end

    it 'returns distinct years in descending order' do
      result = described_class.available_years

      expect(result).to eq([2025, 2024, 2023])
    end
  end
end
