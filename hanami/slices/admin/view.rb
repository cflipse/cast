# auto_register: false
# frozen_string_literal: true

module Admin
  class View < Cast::View
    config.paths += ["app/templates"]
  end
end
