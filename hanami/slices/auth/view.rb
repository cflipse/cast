# auto_register: false
# frozen_string_literal: true

module Auth
  class View < Cast::View
    config.paths += ["app/templates"]
  end
end
