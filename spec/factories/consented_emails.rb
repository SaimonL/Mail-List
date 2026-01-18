FactoryBot.define do
  factory :consented_email do
    user
    email { Faker::Internet.email }
  end
end
