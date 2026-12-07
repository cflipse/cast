# frozen_string_literal: true

module Admin
  module Actions
    module Profiles
      class Create < Admin::Action
        before :require_admin

        def handle(request, response)
          display_name = request.params[:profile][:display_name]

          response.flash[:notice] = "Created profile for #{display_name}"

          response.redirect_to routes.path(:admin_profiles)
        end

        private

        # we've already validated the user is presentj
        def require_admin(request, response)
          return if request.env["warden"].user.admin

          halt 403
        end
      end
    end
  end
end
