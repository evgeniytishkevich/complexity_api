# frozen_string_literal: true

source 'https://rubygems.org'

gem 'rails', '~> 7.2.2', '>= 7.2.2.2'

gem 'httparty'

gem 'sidekiq'

gem 'pg', '>= 1.4'
gem 'redis'

gem 'puma', '>= 5.0'

gem 'tzinfo-data', platforms: %i[windows jruby]

gem 'bootsnap', require: false

gem 'rswag'

group :development, :test do
  gem 'brakeman', require: false
  gem 'debug', platforms: %i[mri windows], require: 'debug/prelude'
  gem 'dotenv-rails'
  gem 'rspec-rails'
  gem 'rubocop-rails-omakase', require: false
end

group :development do
  gem 'rubocop', require: false
  gem 'rubocop-rails', require: false
end
