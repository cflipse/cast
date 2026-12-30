# frozen_string_literal: true

module Admin
  module Actions
    module Profiles
      class Create < Admin::Action
        before :require_admin

        include Deps[
          "repos.profile_repo",
        ]

        params do
          required(:profile).hash do
            required(:display_name).filled(:string)
            required(:login).filled(:string, format?: /^[\.a-zA-Z0-9_-]+$/)
            required(:email).filled(:string, format?: /\w+@\w+/)
            optional(:bio).maybe(:string)
          end
        end

        def handle(request, response)
          if request.params.valid?
            notice = create(request)

            response.flash[:notice] = notice
            response.redirect_to routes.path(:admin_profiles)
          else
            response.status = 422
            response.render(view)
          end
        end

        private

        def create(request)
          display_name = request.params[:profile][:display_name]
          profile_repo.insert(request.params[:profile])

          "Created profile for #{display_name}"
        end

        # we've already validated the user is present
        def require_admin(request, response)
          return if request.env["warden"].user.admin

          halt 403
        end
      end
    end
  end
end
