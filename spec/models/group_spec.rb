require 'rails_helper'

RSpec.describe Group, type: :model do
  describe 'document' do
    it { is_expected.to be_mongoid_document }
    it { is_expected.to have_timestamps }

    it { is_expected.to have_index_for(name: 1).with_options(unique: false) }
  end

  describe 'associations' do
    it { is_expected.to belong_to :user }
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
      it { is_expected.to validate_uniqueness_of(:name).scoped_to(:user_id) }
    end

    context 'length' do
      it { is_expected.to validate_length_of(:name).with_minimum(2).with_maximum(128) }
    end
  end
end
