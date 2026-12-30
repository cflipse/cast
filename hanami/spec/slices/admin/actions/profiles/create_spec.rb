# frozen_string_literal: true

RSpec.describe Admin::Actions::Profiles::Create, :db do
  let(:params) { Hash["warden" => warden, profile: Factory.build(:profile).to_h] }

  let(:current_user) { Factory.build(:profile, :admin) }
  let(:warden) { instance_double Warden::Proxy, user: current_user }

  it "works" do
    response = subject.call(params)
    expect(response.location).to eq "/admin/profiles"
  end
end
