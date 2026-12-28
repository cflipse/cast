RSpec.describe "profile/edit", type: :request do

  it "requires a login" do
    get "/profile/edit"

    expect(last_response.location).to eq "/auth/login"
  end


  it "loads the editing form" do
    skip
    profile = Factory[:profile]

    login_as profile
  end
end
