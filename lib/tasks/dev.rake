namespace :dev do
  desc 'Seed the database'
  task seed: :environment do
    return unless Rails.env.development?
    User.destroy_all

    user = User.create(
      first_name: 'Tom',
      last_name: 'Jerry',
      email: 'tj@example.com',
      password: 'UMCd12xs',
      confirmed_at: Time.now
    )

    group = user.groups.first
  end
end
