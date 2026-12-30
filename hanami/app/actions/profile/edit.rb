# frozen_string_literal: true

module Cast
  module Actions
    module Profile
      class Edit < Cast::Action
        before :require_login

        def handle(request, response)
          response.render view, profile: request.env["warden"].user
        end
      end
    end
  end
end
