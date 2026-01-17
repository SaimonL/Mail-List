namespace :dev do
  desc 'Seed the database'
  task seed: :environment do
    return unless Rails.env.development?
    User.destroy_all

    user = User.create(
      first_name: 'Tom',
      last_name: 'Jerry',
      email: 'jd@example.com',
      password: 'UMCd12xs',
      confirmed_at: Time.now
    )

    group = user.groups.first

    subscription = Subscription.create(user:, group:, name: 'Game Bear')
  end
end
