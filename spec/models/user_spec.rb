require 'rails_helper'

RSpec.describe User, type: :model do
  let(:user) { create(:user) }
  let(:category) { create(:category) }
  let(:year) { 2025 }

  it 'is valid with a name, email and password' do
    user = described_class.new(name: 'Admin', email: 'admin@example.com', password: 'password')
    expect(user).to be_valid
  end

  it 'is invalid without a name' do
    user = described_class.new(name: nil, email: 'admin@example.com', password: 'password')
    expect(user).not_to be_valid
  end

  it 'is invalid without an email' do
    user = described_class.new(name: 'Admin', email: nil, password: 'password')
    expect(user).not_to be_valid
  end

  describe 'invite code' do
    it 'is set on creation and differs between users' do
      other = described_class.create!(name: 'Other', email: 'other@example.com', password: 'password')

      expect(user.invite_code).to be_present
      expect(user.invite_code).not_to eq(other.invite_code)
    end

    it 'must be unique' do
      duplicate = described_class.new(name: 'Duplicate', email: 'duplicate@example.com', password: 'password',
                                      invite_code: user.invite_code)

      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:invite_code]).to be_present
    end
  end

  describe 'email' do
    it 'rejects an address that differs only by letter case' do
      create(:user, email: 'me@example.com')
      duplicate = described_class.new(name: 'Duplicate', email: 'ME@EXAMPLE.COM', password: 'password123')

      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:email]).to include('has already been taken')
    end

    it 'rejects an address that differs only by an invisible character' do
      create(:user, email: 'me@example.com')
      duplicate = described_class.new(name: 'Duplicate', email: "me@example.com\u00a0", password: 'password123')

      expect(duplicate.save).to be(false)
      expect(duplicate.errors[:email]).to include('has already been taken')
    end

    it 'stores the address in lower case and without invisible characters' do
      user = described_class.create!(name: 'Me', email: " \u200bMe@Example.com\u00a0", password: 'password123')

      expect(user.reload.email).to eq('me@example.com')
    end
  end

  describe '#reviews_for_year' do
    let(:movie1) { create(:movie) }
    let(:movie2) { create(:movie) }
    let!(:nomination1) { create(:nomination, movie: movie1, category: category, year: year) }
    let!(:nomination2) { create(:nomination, movie: movie2, category: category, year: year) }

    it 'returns only rated reviews' do
      rated_review = create(:review, user: user, movie: movie1, stars: 8)
      unrated_review = create(:review, user: user, movie: movie2, stars: nil)

      reviews = user.reviews_for_year(year)

      expect(reviews).to include(rated_review)
      expect(reviews).not_to include(unrated_review)
    end
  end

  describe '#watched_movies_count_for_year' do
    let(:movie1) { create(:movie) }
    let(:movie2) { create(:movie) }
    let!(:nomination1) { create(:nomination, movie: movie1, category: category, year: year) }
    let!(:nomination2) { create(:nomination, movie: movie2, category: category, year: year) }

    it 'counts only rated reviews' do
      create(:review, user: user, movie: movie1, stars: 8)
      create(:review, user: user, movie: movie2, stars: nil)

      count = user.watched_movies_count_for_year(year)

      expect(count).to eq(1)
    end
  end

  describe 'password length' do
    it 'rejects passwords shorter than 8 characters' do
      user = build(:user, password: 'abc')

      expect(user).not_to be_valid
      expect(user.errors[:password]).to include(/too short/)
    end

    it 'ignores blank passwords so profile updates stay valid' do
      user = create(:user, password: 'password123')
      user.password = ''

      expect(user).to be_valid
    end
  end
end
