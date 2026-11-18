# frozen_string_literal: true

RSpec.describe Auth::Actions::Failure::Index do
  let(:params) { Hash[] }

  it "works" do
    response = subject.call(params)
    expect(response.status).to eq(403)
  end
end
