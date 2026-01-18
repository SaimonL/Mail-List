require 'rails_helper'

RSpec.describe ConsentedEmail, type: :model do
  describe 'document' do
    it { is_expected.to be_mongoid_document }
    it { is_expected.to have_timestamps }

    it { is_expected.to have_index_for(email: 1).with_options(unique: false) }
    it { is_expected.to have_index_for(unconsented_at: 1).with_options(unique: false) }
  end

  describe 'associations' do
    it { is_expected.to belong_to :user }
  end

  describe 'with fields' do
    it { is_expected.to have_field(:email).of_type(String).with_default_value_of(nil) }
  end

  describe 'validations' do
    context 'presence' do
      it { is_expected.to validate_presence_of(:email) }
    end

    context 'uniqueness' do
      it { is_expected.to validate_uniqueness_of(:email).scoped_to(:user_id) }
    end

    context 'length' do
      it { is_expected.to validate_length_of(:email).with_minimum(5).with_maximum(512) }
    end
  end
end
