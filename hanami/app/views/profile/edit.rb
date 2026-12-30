# frozen_string_literal: true

module Cast
  module Views
    module Profile
      class Edit < Cast::View
        include Deps[
          "relations.profiles"
        ]

        decorate :profile
      end
    end
  end
end
