# frozen_string_literal: true

module Admin
  module Repos
    class ProfileRepo < Admin::DB::Repo

      def insert(attributes)
        root.changeset(:create, attributes.merge(
          uuid: SecureRandom.uuid,
        )).commit
      end
    end
  end
end
