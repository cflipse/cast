# frozen_string_literal: true

module Auth
  module Actions
    module Login
      class Index < Auth::Action
        def handle(request, response)
          response[:host] = request.base_url
          response[:oauth_state] = response.flash[:oauth_state] = SecureRandom.hex
        end
      end
    end
  end
end
