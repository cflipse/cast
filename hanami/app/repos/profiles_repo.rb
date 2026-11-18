module Cast
  module Repos
    class ProfilesRepo < Cast::DB::Repo
      def all = profiles.to_a

      def by_pk(id) = profiles.by_pk(id).one!

      def by_email(email)
        profiles.where(email: email.downcase.strip).to_a
      end
    end
  end
end
