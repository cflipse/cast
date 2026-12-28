# frozen_string_literal: true

module Cast
  module Actions
    module Profile
      class Edit < Cast::Action
        before :require_admin

        def handle(request, response)
          response.render view, profile: request.env["warden"].user
        end

        private

        def require_admin(request, response)
          user = request.env["warden"].user

          response.redirect_to routes.path(:auth_login) unless user
        end
      end
    end
  end
end
