RSpec.describe "POST /admin/profiles", type: :request do

  it "requires a login" do
    post "/admin/profiles"

    expect(last_response.location).to eq "/auth/login"
  end

  context "with a general account", :db do
    let(:profile) { Factory[:profile] }

    it "is forbidden" do
      login_as profile

      post "/admin/profiles"

      expect(last_response.status).to eq 403
    end
  end

  context "as an admin" do
  end
end
