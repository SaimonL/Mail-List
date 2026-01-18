FactoryBot.define do
  factory :subscription do
    name { Faker::Name.name }
    # consented_emails { [create(:)] }
  end
end
