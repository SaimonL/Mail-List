source 'https://rubygems.org'

gem 'rails', '~> 8.1.2'
gem 'bootsnap'
gem 'bigdecimal'
gem 'propshaft'
gem 'puma', '>= 5.0'
gem 'importmap-rails'
gem 'turbo-rails'
gem 'stimulus-rails'
gem 'redis', '>= 4.0.1'
gem 'mongoid'
gem 'tzinfo-data'
gem 'bootstrap', require: false
gem 'kamal', require: false
gem 'thruster', require: false
gem 'haml-rails'

group :development, :test do
  gem 'debug', platforms: %i[ mri windows ], require: 'debug/prelude'
  gem 'bundler-audit', require: false
  gem 'brakeman', require: false
  gem 'rubocop-rails-omakase', require: false
  gem 'pry-rails'
  gem 'better_errors'
  gem 'binding_of_caller'
end

group :development do
  gem 'web-console'
end

group :test do
  gem 'rspec-rails'
  gem 'mongoid-rspec'
  gem 'rspec-its'
end
