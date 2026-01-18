# frozen_string_literal: true

RSpec.shared_context 'user support' do
  let(:user) { FactoryBot.create(:user, email: Faker::Internet.email) }
end
