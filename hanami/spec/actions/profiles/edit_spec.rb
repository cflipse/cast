# frozen_string_literal: true

RSpec.describe Cast::Actions::Profile::Edit do
  let(:params) { Hash["warden" => warden] }

  let(:warden) { instance_double Warden::Proxy, user: current_user }

  context "when logged in" do
    let(:current_user) { Factory.build(:profile, :admin) }

    it "works" do
      response = subject.call(params)
      expect(response).to be_successful
    end
  end

  context "when not logged in" do
    let(:current_user) { nil }

    it "redirects to login" do
      response = subject.call(params)
      expect(response.location).to eq "/auth/login"
    end
  end
end
