# frozen_string_literal: true

module Cast
  module Actions
    module Profile
      class Update < Cast::Action
        before :require_login

        include Deps[
          "relations.profiles",
        ]

        params do
          required(:profile).hash do
            required(:display_name).filled(:string)
            required(:bio).filled(:string)
          end
        end

        def handle(request, response)
          user = request.env["warden"].user

          if request.params.valid?
            profiles.by_pk(user.id)
              .changeset(:update, request.params[:profile])
              .commit

            response.flash[:notice] = "Updated your profile"
            response.redirect_to routes.path(:edit_profile)
          else
            response.status = 422
            response.render(view, profile: user)
          end
        end
      end
    end
  end
end
