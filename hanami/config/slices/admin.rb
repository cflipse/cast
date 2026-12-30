module Admin
  class Slice < Hanami::Slice
    config.db.import_from_parent = true
  end
end
