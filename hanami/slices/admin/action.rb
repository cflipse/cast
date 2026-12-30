# auto_register: false
# frozen_string_literal: true

module Admin
  class Action < Cast::Action
    before :login_required!

    private

    def login_required!(request, response)
      user = request.env["warden"]&.user

      response.redirect_to routes.path(:auth_login) unless user
    end
  end
end
