# frozen_string_literal: true

RSpec.describe Cast::Actions::Profile::Update do
  let(:params) { Hash["warden" => warden] }
  let(:warden) { instance_double Warden::Proxy, user: current_user }

  context "when not logged in" do
    let(:current_user) { nil }

    it "redirects to login" do
      response = subject.call(params)
      expect(response.location).to eq "/auth/login"
    end
  end

  context "when logged in" do
    let(:current_user) { Factory.build(:profile) }

    it "redirects to the profile" do
      input = { display_name: "John Doe", bio: "nobody knows" }

      response = subject.call(params.merge(profile: input))
      expect(response.location).to eq "/profile/edit"
    end

    it "re-renders when bad input is received" do
      response = subject.call(params.merge(profile: {}))

      expect(response.status).to eq 422
      page = Capybara.string(response.body.join)

      expect(page).to have_field("Display name")
    end
  end
end
