# frozen_string_literal: true

module Auth
  module Actions
    module Callback
      class Index < Auth::Action
        include Deps["oauth"]

        def handle(request, response)
          tokens = oauth.call(
            expected: request.flash[:oauth_state],
            state: request.params["state"],
            code: request.params["code"],
            base_url: request.base_url
          )

          response[:tokens] = tokens
        end
      end
    end
  end
end
