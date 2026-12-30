# frozen_string_literal: true

require "capybara/rspec"

Capybara.app = Hanami.app

RSpec.configure do |config|
  config.before(:suite) { Hanami.app.start :warden }
  config.include Warden::Test::Helpers, type: :feature

  config.after(type: :feature) do
    Capybara.reset_session!
    Warden.test_reset!
  end
end
