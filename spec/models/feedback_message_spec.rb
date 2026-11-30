require 'rails_helper'

RSpec.describe FeedbackMessage, type: :model do
  describe 'validations' do
    it 'is valid with a kind, an e-mail and a long enough message' do
      expect(build(:feedback_message)).to be_valid
    end

    it 'is valid without a user' do
      expect(build(:feedback_message, user: nil)).to be_valid
    end

    it 'is invalid without a kind' do
      feedback = build(:feedback_message, kind: nil)

      expect(feedback).not_to be_valid
      expect(feedback.errors[:kind]).to be_present
    end

    it 'is invalid with an unknown kind' do
      feedback = build(:feedback_message, kind: :question)

      expect(feedback).not_to be_valid
      expect(feedback.errors[:kind]).to be_present
    end

    it 'is invalid without an e-mail' do
      feedback = build(:feedback_message, email: nil)

      expect(feedback).not_to be_valid
      expect(feedback.errors[:email]).to be_present
    end

    it 'is invalid with a malformed e-mail' do
      feedback = build(:feedback_message, email: 'not-an-e-mail')

      expect(feedback).not_to be_valid
      expect(feedback.errors[:email]).to include('does not look like an e-mail address')
    end

    it 'is valid with a message of exactly 20 characters' do
      expect(build(:feedback_message, message: 'a' * 20)).to be_valid
    end

    it 'is invalid with a message shorter than 20 characters' do
      feedback = build(:feedback_message, message: 'short')

      expect(feedback).not_to be_valid
      expect(feedback.errors[:message]).to include('must be at least 20 characters long.')
    end

    it 'is invalid without a message' do
      feedback = build(:feedback_message, message: ' ')

      expect(feedback).not_to be_valid
      expect(feedback.errors[:message]).to be_present
    end
  end

  describe 'when the author deletes their account' do
    it 'keeps the message and forgets the user' do
      user = create(:user)
      feedback = create(:feedback_message, user: user)

      user.destroy

      expect(feedback.reload).to be_persisted
      expect(feedback.user).to be_nil
    end
  end

  describe 'kinds' do
    it 'knows both kinds' do
      expect(described_class.kinds).to eq('bug_report' => 0, 'feature_request' => 1)
    end
  end

  describe 'associations' do
    it 'can belong to a signed-in user' do
      user = create(:user)

      expect(create(:feedback_message, user: user).user).to eq(user)
    end
  end
end
