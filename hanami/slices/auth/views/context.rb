# auto_register: false
# frozen_string_literal: true

module Auth
  module Views
    class Context < Cast::View::Context
      # Define your view context here. See https://hanakai.org/learn/hanami/views/context/ for details.
      def current_user = nil
    end
  end
end
