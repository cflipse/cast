# frozen_string_literal: true

RSpec.describe Cast::Views::Parts::Profile do
  subject { described_class.new(value:, markdown:) }

  let(:value) { double "profile" }
  let(:markdown) { instance_double(Cast::Markdown, to_html: "") }


  it "works" do
    expect(subject).to be_kind_of(described_class)
  end

  describe "#bio" do
    it "sanititzes the bio" do
      allow(value).to receive(:bio).and_return "foo"
      subject.bio

      expect(markdown).to have_received(:to_html).with("foo")
    end
  end

end

