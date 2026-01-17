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

    consented_email = ConsentedEmail.create(user:, email: 'tj@example.com')

    subscription = Subscription.create(user:, group:, name: 'Game Bear')
    subscription.consented_emails << consented_email
    subscription.save
  end
end
