# auto_register: false
# frozen_string_literal: true

require "hanami/action"
require "dry/monads"

module Cast
  class Action < Hanami::Action
    # Provide `Success` and `Failure` for pattern matching on operation results
    include Dry::Monads[:result]

    def require_login(request, response)
      user = request.env["warden"]&.user
      response.redirect_to routes.path(:auth_login) unless user
    end
  end
end
