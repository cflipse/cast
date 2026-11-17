RSpec.describe "Authentication", :db, type: :request do
  let(:profile) { Factory[:profile] }

  it "succeeds" do
    login_as profile

    get "/"
    page = Capybara.string(last_response.body)
    expect(page).to have_text(profile.display_name)
  end

  it "links to google oauth" do
    get "/auth/login"
    page = Capybara.string(last_response.body)

    link  = page.find_link("Login via Google")[:href]
    query = Rack::Utils.parse_query(URI(link).query)

    expect(query).to include("redirect_uri" => "http://example.org/auth/callback")
  end


end
