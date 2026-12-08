require 'rails_helper'

RSpec.describe SetNominations do
  describe '#apply' do
    let(:best_picture) { create(:category, :best_picture) }
    let(:best_director) { create(:category, :best_director) }
    let(:best_actor) { create(:category, :best_actor) }

    it 'builds one nomination per category with the given year for a new movie' do
      movie = build(:movie)
      change = described_class.new(movie)
      change.apply([best_picture.id, best_director.id], year: 2027, names: { best_director.id => 'Brady Corbet' })
      movie.save!

      expect(movie.nominations.order(:category_id).pluck(:category_id, :year))
        .to contain_exactly([best_director.id, 2027], [best_picture.id, 2027])
    end

    it 'gives a new category the given year and keeps the year of a nomination that stays' do
      movie = create(:movie)
      create(:nomination, movie: movie, category: best_picture, year: 2026)

      change = described_class.new(movie)
      change.apply([best_picture.id, best_actor.id], year: 2027, names: { best_actor.id => 'Timothée Chalamet' })
      change.save

      expect(movie.nominations.reload.order(:category_id).pluck(:category_id, :year))
        .to contain_exactly([best_actor.id, 2027], [best_picture.id, 2026])
    end

    it 'removes the nominations of categories that are no longer listed' do
      movie = create(:movie)
      create(:nomination, movie: movie, category: best_picture, year: 2026)
      create(:nomination, movie: movie, category: best_director, year: 2026)

      change = described_class.new(movie)
      change.apply([best_picture.id], year: 2027)
      change.save

      expect(movie.nominations.reload.pluck(:category_id)).to contain_exactly(best_picture.id)
    end

    it 'ignores the blank id the form sends for an empty list' do
      movie = build(:movie)
      change = described_class.new(movie)
      change.apply(['', ''], year: 2027)
      movie.save!

      expect(movie.nominations).to be_empty
    end

    it 'gives each typed line its own nomination, with that name' do
      movie = build(:movie)
      change = described_class.new(movie)
      change.apply([best_actor.id], year: 2027, names: { best_actor.id => "Sean Penn\nBenicio del Toro" })
      movie.save!

      expect(movie.nominations.order(:id).pluck(:name, :year)).to eq([['Sean Penn', 2027], ['Benicio del Toro', 2027]])
    end

    it 'renames an existing nomination and adds one for an extra line' do
      movie = create(:movie)
      create(:nomination, movie: movie, category: best_actor, year: 2026, name: 'Old Name')

      change = described_class.new(movie)
      change.apply([best_actor.id], year: 2027, names: { best_actor.id => "Sean Penn\nBenicio del Toro" })
      change.save

      expect(movie.nominations.reload.order(:id).pluck(:name, :year))
        .to eq([['Sean Penn', 2026], ['Benicio del Toro', 2027]])
    end

    it 'leaves an existing nomination alone when nothing is typed for it' do
      movie = create(:movie)
      create(:nomination, movie: movie, category: best_actor, year: 2026, name: nil)

      change = described_class.new(movie)
      change.apply([best_actor.id], year: 2027)
      change.save

      expect(movie.nominations.reload.pluck(:name, :year)).to eq([[nil, 2026]])
    end

    it 'is invalid when a new nomination for an award that names a person has no name' do
      movie = build(:movie)
      change = described_class.new(movie)
      change.apply([best_picture.id, best_actor.id], year: 2027)

      expect(movie).not_to be_valid
      expect(movie.errors.full_messages).to include('Best Actor: type who is nominated')
    end
  end
end
