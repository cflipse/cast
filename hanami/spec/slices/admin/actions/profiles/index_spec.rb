# frozen_string_literal: true

RSpec.describe Admin::Actions::Profiles::Index do
  let(:params) { Hash["warden" => warden] }

  let(:current_user) { Factory.build(:profile, :admin) }
  let(:warden) { instance_double Warden::Proxy, user: current_user }

  it "works" do
    response = subject.call(params)
    expect(response).to be_successful
  end
end
