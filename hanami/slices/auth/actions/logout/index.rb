# frozen_string_literal: true

module Auth
  module Actions
    module Logout
      class Index < Auth::Action
        def handle(request, response)
          request.env["warden"].logout

          response.redirect_to "/"
        end
      end
    end
  end
end
