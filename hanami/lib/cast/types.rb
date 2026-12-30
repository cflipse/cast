# frozen_string_literal: true

require "dry/types"

module Cast
  Types = Dry.Types(default: :strict)

  module Types
    # Define your custom types here
    UUID = Types::String.constrained(format: /^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$/)
  end
end
