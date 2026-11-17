# frozen_string_literal: true

module Auth
  module Views
    module Callback
      class Index < Auth::View
        expose :tokens
      end
    end
  end
end
