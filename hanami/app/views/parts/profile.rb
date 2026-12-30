# auto_register: false
# frozen_string_literal: true

module Cast
  module Views
    module Parts
      class Profile < Cast::Views::Part
        include Deps["markdown"]

        def bio  = markdown.to_html(super)
      end
    end
  end
end
