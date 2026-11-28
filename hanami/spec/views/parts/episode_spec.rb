# frozen_string_literal: true

RSpec.describe Cast::Views::Parts::Episode do
  subject(:episode) { described_class.new(value:) }
  let(:value) { double("episode") }

  it "works" do
    expect(subject).to be_kind_of(described_class)
  end

  describe "#display_title" do
    context "when no episode number is given" do
      let(:value) { Factory.build(:episode, number: nil, name: "testing out") }

      it "uses the bare name" do
        expect(episode.title).to eq "testing out"
      end
    end

    context "with a provided episode number" do
      let(:value) { Factory.build(:episode, number: 33, name: "Here we go again") }

      it "includes the episode number prefix" do
        expect(episode.title).to eq "Episode 33: Here we go again"
      end
    end
  end
end
