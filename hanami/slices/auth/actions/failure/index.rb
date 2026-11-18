# frozen_string_literal: true

module Auth
  module Actions
    module Failure
      class Index < Auth::Action
        def handle(request, response)
          response.status = :forbidden
        end
      end
    end
  end
end
