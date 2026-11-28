# auto_register: false
# frozen_string_literal: true

module Cast
  module Views
    module Parts
      class Episode < Cast::Views::Part
        include Deps["markdown"]

        include Uploaders::AudioUploader::Attachment(:audio)

        def description = markdown.to_html(super)
        def show_notes = markdown.to_html(super)

        def title
          return name unless number

          "Episode #{number}: #{name}"
        end
      end
    end
  end
end
