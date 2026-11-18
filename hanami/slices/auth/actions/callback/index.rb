# frozen_string_literal: true

module Auth
  module Actions
    module Callback
      class Index < Auth::Action
        def handle(request, response)
          request.env["warden"].authenticate!(:oauth)

          response.redirect_to "/"
        end
      end
    end
  end
end
