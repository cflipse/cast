# frozen_string_literal: true

require "capybara/rspec"

Capybara.app = Hanami.app

RSpec.configure do |config|
  config.after(type: :request) { Capybara.reset_session! }
  config.after(type: :feature) { Capybara.reset_session! }
end
