require 'rails_helper'

RSpec.describe MovieReviewsQuery do
  let(:movie) { create(:movie) }
  let(:viewer) { create(:user) }
  let(:mate) { create(:user, name: 'Followed Mate') }
  let(:stranger) { create(:user, name: 'Other User') }

  before do
    Follow.create!(follower: viewer, followed: mate)
  end

  it 'orders reviews by watched_on descending for a guest' do
    older = create(:review, movie: movie, user: mate, watched_on: 3.days.ago)
    newer = create(:review, movie: movie, user: stranger, watched_on: 1.day.ago)

    result = described_class.new(movie).results

    expect(result).to eq([newer, older])
  end

  it 'places followed mates before other users even when another user watched more recently' do
    mate_review = create(:review, movie: movie, user: mate, watched_on: 5.days.ago)
    stranger_review = create(:review, movie: movie, user: stranger, watched_on: 1.day.ago)

    result = described_class.new(movie, viewer: viewer).results

    expect(result).to eq([mate_review, stranger_review])
  end

  it 'returns only followed mates when scope is mates' do
    mate_review = create(:review, movie: movie, user: mate, watched_on: 2.days.ago)
    create(:review, movie: movie, user: stranger, watched_on: 1.day.ago)

    result = described_class.new(movie, viewer: viewer, scope: :mates).results

    expect(result).to eq([mate_review])
  end
end
