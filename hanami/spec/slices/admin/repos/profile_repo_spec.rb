RSpec.describe Admin::Repos::ProfileRepo, :db do
  subject(:repo) { described_class.new }
  subject(:profiles) { Admin::Slice["relations.profiles"] }

  describe "#insert" do
    it "creates a new entry" do
      expect {
        repo.insert({
          display_name: "John Doe",
          login: "jdoe",
          email: "jdoe@example.com",
        })
      }.to change { profiles.count }.by 1
    end

    it "sets a UUID" do
      profile = repo.insert({
        display_name: "John Doe",
        login: "jdoe",
        email: "jdoe@example.com",
      })

      expect(Cast::Types::UUID).to be_valid(profile.uuid)
    end
  end
end
