# frozen_string_literal: true

module Admin
  module Actions
    module Profiles
      class Create < Admin::Action
        def handle(request, response)
          display_name = request.params[:profile][:display_name]

          response.flash[:notice] = "Created profile for #{display_name}"

          response.redirect_to routes.path(:admin_profiles)
        end
      end
    end
  end
end
