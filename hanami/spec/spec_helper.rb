# frozen_string_literal: true

require "simplecov"
SimpleCov.start do
  cover_views

  skip "/config/"
  skip "/spec/"

  group "Main", "app"
  group "Auth", "slices/auth/"
  group "Admin", "slices/admin/"
  group "lib", "lib/"
end

require "pathname"
SPEC_ROOT = Pathname(__dir__).realpath.freeze

ENV["HANAMI_ENV"] ||= "test"
require "hanami/prepare"

SPEC_ROOT.glob("support/**/*.rb").each { |f| require f }
