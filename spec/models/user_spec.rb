require 'rails_helper'

RSpec.describe User, type: :model do
  let(:user) { create(:user) }
  let(:group) { user.groups.first }

  describe 'document' do
    it { is_expected.to be_mongoid_document }
    it { is_expected.to have_timestamps }

    it { is_expected.to have_index_for(email: 1).with_options(unique: true) }
  end

  describe 'associations' do
    it { is_expected.to have_many :groups }
  end

  describe 'with fields' do
      it { is_expected.to have_field(:first_name).of_type(String).with_default_value_of(nil) }
      it { is_expected.to have_field(:last_name).of_type(String).with_default_value_of(nil) }
      it { is_expected.to have_field(:email).of_type(String).with_default_value_of(nil) }
      it { is_expected.to have_field(:encrypted_password).of_type(String).with_default_value_of(nil) }
      it { is_expected.to have_field(:reset_password_token).of_type(String).with_default_value_of(nil) }
      it { is_expected.to have_field(:current_sign_in_ip).of_type(String).with_default_value_of(nil) }
      it { is_expected.to have_field(:last_sign_in_ip).of_type(String).with_default_value_of(nil) }
      it { is_expected.to have_field(:confirmation_token).of_type(String).with_default_value_of(nil) }
      it { is_expected.to have_field(:unconfirmed_email).of_type(String).with_default_value_of(nil) }
      it { is_expected.to have_field(:unlock_token).of_type(String).with_default_value_of(nil) }

      it { is_expected.to have_field(:reset_password_sent_at).of_type(Time).with_default_value_of(nil) }
      it { is_expected.to have_field(:remember_created_at).of_type(Time).with_default_value_of(nil) }
      it { is_expected.to have_field(:current_sign_in_at).of_type(Time).with_default_value_of(nil) }
      it { is_expected.to have_field(:last_sign_in_at).of_type(Time).with_default_value_of(nil) }
      it { is_expected.to have_field(:confirmed_at).of_type(Time).with_default_value_of(nil) }
      it { is_expected.to have_field(:confirmation_sent_at).of_type(Time).with_default_value_of(nil) }
      it { is_expected.to have_field(:locked_at).of_type(Time).with_default_value_of(nil) }

      it { is_expected.to have_field(:sign_in_count).of_type(Integer).with_default_value_of(0) }
      it { is_expected.to have_field(:failed_attempts).of_type(Integer).with_default_value_of(0) }
  end

  describe 'validations' do
    context 'presence' do
      it { is_expected.to validate_presence_of(:first_name) }
      it { is_expected.to validate_presence_of(:last_name) }
      it { is_expected.to validate_presence_of(:email) }
      it { is_expected.to validate_presence_of(:encrypted_password) }
    end

    context 'uniqueness' do
      it { is_expected.to validate_uniqueness_of(:last_name).scoped_to(:first_name) }
      it { is_expected.to validate_uniqueness_of(:email) }
    end

    context 'length' do
      it { is_expected.to validate_length_of(:first_name).with_maximum(128) }
      it { is_expected.to validate_length_of(:last_name).with_maximum(128) }
      it { is_expected.to validate_length_of(:email).with_minimum(5).with_maximum(512) }
    end
  end

  describe 'after creation' do
    context 'group' do
      subject { group }

      its(:name) { is_expected.to eq('Default') }

      it 'will have a group' do
        expect(group).not_to be_nil
      end
    end
  end
end
