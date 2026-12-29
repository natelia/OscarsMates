require 'rails_helper'

RSpec.describe 'Invite prompts', type: :request do
  let(:user) { create(:user) }
  let(:mate) { create(:user) }
  let(:movie) { create(:movie) }
  let!(:nomination) { create(:nomination, movie: movie, category: create(:category), year: 2025) }
  let(:invite_href) { %(/users/#{user.id}#invite-mates) }

  def sign_in(user)
    post create_session_path, params: { email: user.email, password: 'password' }
  end

  describe 'on the Timeline' do
    it 'offers the invite link to a user who follows nobody' do
      sign_in(user)

      get '/2025/timeline'

      expect(response.body).to include('No reviews from your mates yet.', invite_href)
    end

    it 'stays quiet once the user follows someone' do
      Follow.create!(follower: user, followed: mate)
      sign_in(user)

      get '/2025/timeline'

      expect(response.body).to include('No reviews from your mates yet.')
      expect(response.body).not_to include(invite_href)
    end
  end

  describe 'on the Mates page' do
    it 'tells a user who follows nobody that only they are listed, with the invite link' do
      sign_in(user)

      get users_path, params: { year: 2025 }

      expect(response.body).to include('the ranking lists only you', invite_href)
    end

    it 'stays quiet once the user follows someone' do
      Follow.create!(follower: user, followed: mate)
      sign_in(user)

      get users_path, params: { year: 2025 }

      expect(response.body).not_to include(invite_href, 'the ranking lists only you')
    end
  end

  describe 'on the film page' do
    it 'turns the empty mates rating into an invite' do
      sign_in(user)

      get "/2025/movies/#{movie.slug}"

      expect(response.body).to include('Mates:', 'invite a mate', %(href="#{invite_href}"))
    end

    it 'keeps the dash for a guest' do
      get "/2025/movies/#{movie.slug}"

      expect(response.body).to include('Mates: –')
      expect(response.body).not_to include('invite a mate')
    end

    it 'keeps the dash when the user has mates who did not rate the film' do
      Follow.create!(follower: user, followed: mate)
      sign_in(user)

      get "/2025/movies/#{movie.slug}"

      expect(response.body).to include('Mates: –')
      expect(response.body).not_to include('invite a mate')
    end
  end
end
