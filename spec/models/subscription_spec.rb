require 'rails_helper'

RSpec.describe Subscription, type: :model do
  include_context 'user support'
  include_context 'group support'

  let(:subscription) { create(:subscription, user:, group:) }

  describe 'document' do
    it { is_expected.to be_mongoid_document }
    it { is_expected.to have_timestamps }

    it { is_expected.to have_index_for(name: 1).with_options(unique: false) }
  end

  describe 'associations' do
    it { is_expected.to belong_to :user }
    it { is_expected.to belong_to :group }
  end

  describe 'with fields' do
    it { is_expected.to have_field(:name).of_type(String).with_default_value_of(nil) }
    it { is_expected.to have_field(:description).of_type(String).with_default_value_of(nil) }
  end

  describe 'validations' do
    context 'presence' do
      it { is_expected.to validate_presence_of(:name) }
    end

    context 'uniqueness' do
      it { is_expected.to validate_uniqueness_of(:name).scoped_to(:group_id) }
    end

    context 'length' do
      it { is_expected.to validate_length_of(:name).with_maximum(255) }
      it { is_expected.to validate_length_of(:description).with_maximum(2048) }
    end
  end

  describe '#emails' do
    let(:consented_email) { create(:consented_email, user:) }

    before do
      subscription.consented_emails << consented_email
      subscription.save
    end

    it 'returns array of email addresses' do
      expect(subscription.emails).to eq [ consented_email.email ]
    end
  end
end
