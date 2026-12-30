# frozen_string_literal: true

module Cast
  module Views
    module Episode
      class Show < Cast::View

        include Deps[
          "repos.podcast_repo",
          "repos.episode_repo",
        ]

        decorate :podcast do |podcast_id:|
          podcast_repo.by_slug(podcast_id)
        end

        decorate :episode do |podcast, id:|
          episode_repo.find(podcast.id, id)
        end
      end
    end
  end
end
