# frozen_string_literal: true

module Auth
  module Actions
    module Callback
      class Index < Auth::Action
        include Deps["oauth"]

        def handle(request, response)
          state = request.flash[:oauth_state]

          tokens = oauth.call(request.params, state:, base_url: request.base_url)

          response[:tokens] = tokens

        end
      end
    end
  end
end
