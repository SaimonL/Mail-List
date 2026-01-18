# frozen_string_literal: true

RSpec.shared_context 'group support' do
  let(:group) { FactoryBot.create(:group, user:, name: 'Water') }
end
