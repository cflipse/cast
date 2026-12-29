# frozen_string_literal: true

module Cast
  module Views
    module Profile
      class Edit < Cast::View
        include Deps[
          "relations.profiles"
        ]

        expose :profile
      end
    end
  end
end
