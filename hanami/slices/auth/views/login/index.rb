# frozen_string_literal: true

module Auth
  module Views
    module Login
      class Index < Auth::View
        include Deps["oauth"]

        expose :auth_url do |host:, oauth_state:|
          oauth.authorization_uri(base_url: host, state: oauth_state)
        end
      end
    end
  end
end
