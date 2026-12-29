require 'rails_helper'

RSpec.describe Movie, type: :model do
  let(:user) { create(:user) }
  let(:movie) { create(:movie) }

  describe 'validations' do
    it 'is invalid if rating is below 0' do
      movie = build(:movie, rating: -3)
      expect(movie).not_to be_valid
      expect(movie.errors[:rating]).to include('must be greater than or equal to 0')
    end

    it 'is invalid if rating is above 10' do
      movie = build(:movie, rating: 13)
      expect(movie).not_to be_valid
      expect(movie.errors[:rating]).to include('must be less than or equal to 10')
    end

    it 'is invalid if title is not unique' do
      movie = create(:movie)
      duplicate = build(:movie, title: movie.title)
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:title]).to include('has already been taken')
    end

    it 'is invalid if runtime is not an integer' do
      movie = build(:movie, runtime: 121.123)
      expect(movie).not_to be_valid
      expect(movie.errors[:runtime]).to include('must be an integer')
    end

    %i[title english_title where_to_watch runtime rating url picture_url].each do |attr|
      it "is invalid without #{attr}" do
        movie = build(:movie)
        movie[attr] = nil
        expect(movie).not_to be_valid
        expect(movie.errors[attr]).to include("can't be blank")
      end
    end
  end

  describe '#set_nominated_categories' do
    let(:best_picture) { create(:category, :best_picture) }
    let(:best_director) { create(:category, :best_director) }
    let(:best_actor) { create(:category, :best_actor) }

    it 'builds one nomination per category with the given year for a new movie' do
      movie = build(:movie)
      movie.set_nominated_categories([best_picture.id, best_director.id], year: 2027)
      movie.save!

      expect(movie.nominations.order(:category_id).pluck(:category_id, :year))
        .to contain_exactly([best_director.id, 2027], [best_picture.id, 2027])
    end

    it 'gives a new category the given year and keeps the year of a nomination that stays' do
      movie = create(:movie)
      create(:nomination, movie: movie, category: best_picture, year: 2026)

      movie.set_nominated_categories([best_picture.id, best_actor.id], year: 2027)

      expect(movie.nominations.order(:category_id).pluck(:category_id, :year))
        .to contain_exactly([best_actor.id, 2027], [best_picture.id, 2026])
    end

    it 'removes the nominations of categories that are no longer listed' do
      movie = create(:movie)
      create(:nomination, movie: movie, category: best_picture, year: 2026)
      create(:nomination, movie: movie, category: best_director, year: 2026)

      movie.set_nominated_categories([best_picture.id], year: 2027)

      expect(movie.nominations.pluck(:category_id)).to contain_exactly(best_picture.id)
    end

    it 'ignores the blank id the form sends for an empty list' do
      movie = build(:movie)
      movie.set_nominated_categories(['', ''], year: 2027)
      movie.save!

      expect(movie.nominations).to be_empty
    end

    it 'stores the typed additional info with the new nomination' do
      movie = build(:movie)
      movie.set_nominated_categories([best_picture.id], year: 2027,
                                                        additional_info: { best_picture.id => 'Cillian Murphy' })
      movie.save!

      expect(movie.nominations.pluck(:additional_info)).to eq(['Cillian Murphy'])
    end

    it 'changes the additional info of a nomination that stays, and leaves it alone when nothing is typed' do
      movie = create(:movie)
      create(:nomination, movie: movie, category: best_actor, year: 2026, additional_info: 'Old Name')

      movie.set_nominated_categories([best_actor.id], year: 2027,
                                                      additional_info: { best_actor.id => 'Cillian Murphy' })
      expect(movie.nominations.pluck(:additional_info, :year)).to eq([['Cillian Murphy', 2026]])

      movie.set_nominated_categories([best_actor.id], year: 2027)
      expect(movie.nominations.pluck(:additional_info)).to eq(['Cillian Murphy'])
    end

    it 'creates the nomination without info when the field is left empty, as the form sends it' do
      movie = create(:movie)
      create(:nomination, movie: movie, category: best_picture, year: 2026)
      empty_fields = { best_picture.id => [''], best_actor.id => [''], best_director.id => [''] }

      movie.set_nominated_categories([best_picture.id, best_actor.id], year: 2027, additional_info: empty_fields)
      movie.set_nominated_categories([best_director.id, best_picture.id], year: 2027, additional_info: empty_fields)

      expect(movie.nominations.reload.order(:category_id).pluck(:category_id, :year))
        .to contain_exactly([best_director.id, 2027], [best_picture.id, 2026])
    end

    it 'adds a nomination for each extra typed value' do
      movie = create(:movie)
      create(:nomination, movie: movie, category: best_actor, year: 2026, additional_info: 'Sean Penn')

      typed = ['Sean Penn', 'Benicio del Toro']
      movie.set_nominated_categories([best_actor.id], year: 2027, additional_info: { best_actor.id => typed })

      expect(movie.nominations.order(:id).pluck(:additional_info,
                                                :year)).to eq([['Sean Penn', 2026], ['Benicio del Toro', 2027]])
    end

    it 'leaves a nomination as it is when its field is empty' do
      movie = create(:movie)
      create(:nomination, movie: movie, category: best_actor, year: 2026, additional_info: 'Sean Penn')
      create(:nomination, movie: movie, category: best_actor, year: 2026, additional_info: 'Benicio del Toro')

      movie.set_nominated_categories([best_actor.id], year: 2027,
                                                      additional_info: { best_actor.id => ['', 'Benicio del Toro'] })

      expect(movie.nominations.order(:id).pluck(:additional_info)).to eq(['Sean Penn', 'Benicio del Toro'])
    end
  end

  describe 'trailer' do
    it 'is optional and takes a link' do
      expect(build(:movie, trailer_url: nil)).to be_valid
      expect(build(:movie, trailer_url: 'https://www.youtube.com/watch?v=abc')).to be_valid

      movie = build(:movie, trailer_url: 'youtube.com/watch?v=abc')
      expect(movie).not_to be_valid
      expect(movie.errors[:trailer_url]).to include('must start with http:// or https://')
    end
  end

  describe '#average_stars' do
    it 'calculates average from rated reviews only' do
      create(:review, movie: movie, stars: 8)
      create(:review, movie: movie, stars: 6)
      create(:review, movie: movie, stars: nil) # Unrated - should be excluded

      expect(movie.average_stars).to eq(7.0)
    end

    it 'returns 0.0 when all reviews are unrated' do
      create(:review, movie: movie, stars: nil)
      create(:review, movie: movie, stars: nil)

      expect(movie.average_stars).to eq(0.0)
    end

    it 'returns 0.0 when there are no reviews' do
      expect(movie.average_stars).to eq(0.0)
    end
  end

  describe '#mates_average_stars' do
    let(:mate1) { create(:user) }
    let(:mate2) { create(:user) }

    before do
      Follow.create!(follower: user, followed: mate1)
      Follow.create!(follower: user, followed: mate2)
    end

    it 'calculates average from rated mate reviews only' do
      movie2 = create(:movie)
      create(:review, user: mate1, movie: movie, stars: 9)
      create(:review, user: mate2, movie: movie2, stars: 7)
      create(:review, user: create(:user), movie: movie, stars: 5) # Not a mate
      create(:review, user: mate1, movie: movie2, stars: nil) # Unrated - excluded

      expect(movie.mates_average_stars(user)).to eq(9.0)
    end

    it 'returns 0.0 when mates have only unrated reviews' do
      create(:review, user: mate1, movie: movie, stars: nil)

      expect(movie.mates_average_stars(user)).to eq(0.0)
    end
  end
end
