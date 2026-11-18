RSpec.describe "Authentication", :db, type: :request do
  let(:profile) { Factory[:profile] }

  it "succeeds" do
    login_as profile

    get "/"
    page = Capybara.string(last_response.body)
    expect(page).to have_text(profile.display_name)
  end

  it "redirects to google oauth" do
    get "/auth/login"

    uri = URI(last_response.location)

    aggregate_failures do
      expect(uri.host).to eq("accounts.google.com")
      expect(uri.path).to eq("/o/oauth2/v2/auth")
    end
  end
end
