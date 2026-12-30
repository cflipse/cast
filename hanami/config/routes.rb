# frozen_string_literal: true

module Cast
  class Routes < Hanami::Routes
    # Add your routes here. See https://hanakai.org/learn/hanami/routing/ for details.
    root to: "home.index"

    get "/podcasts/:id(.:format)", to: "podcast.show", as: :podcast
    get "/podcasts/:podcast_id/episodes/:id", to: "episode.show", as: :episode

    get "/up", to: "health.show"

    resource :profile, only: %i[edit update]

    slice :admin, at: "/admin" do
      resources :profiles, only: %i[create index new]
    end

    slice :auth, at: "/auth" do
      get "/login", to: "login.index", as: :login
      get "/callback", to: "callback.index"
      get "/failure", to: "failure.index"
      get "/logout", to: "logout.index", as: :logout
    end
    get "/profiles/:id/edit", to: "profiles.edit"
    patch "/profile/:id", to: "profile.update"
  end
end
