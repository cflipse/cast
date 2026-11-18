Hanami.app.register_provider(:warden) do
  prepare do
    require "warden"
    require "securerandom"
  end

  start do
    Warden::Strategies.add(:oauth) do
      def valid? = true

      def authenticate!
        oauth = Auth::Slice["oauth"]
        repo = Hanami.app["repos.profiles_repo"]
        base_url = "#{request.scheme}://#{request.host_with_port}"

        # inital auth request
        if params["code"].to_s.empty?
          state = SecureRandom.hex(24)
          session[:oauth_state] = state

          return redirect! oauth.authorization_uri(state:, base_url:)
        end

        # Step2 callback:
        result = oauth.call(
          code: params["code"],
          state: params["state"],
          expected: session.delete(:oauth_state),
          base_url: base_url
        )

        # we _only_ want to succeed with existing users
        lookup = result.bind do |attrs|
          profiles = repo.by_email(attrs["email"])

          if profiles.size == 1
            Dry::Monads::Success(profiles.first)
          elsif profiles.size == 0
            Dry::Monads::Failure[:unknown_profile, attrs]
          elsif profiles.size > 1
            # this should never happen
            Dry::Monads::Failure[:too_many_profiles, attrs]
          end
        end

        case lookup
        in Dry::Monads::Success(profile)
          success!(profile)
        in Dry::Monads::Failure[reason, *]
          fail! reason.to_s
        end
      end
    end

    Warden::Manager.serialize_into_session { |profile| profile.id }
    Warden::Manager.serialize_from_session { |id| Hanami.app["repos.profiles_repo"].by_pk(id) }
  end
end
