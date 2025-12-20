require 'rails_helper'

RSpec.describe "games/show", type: :view do
  let(:game) { create(:game) }

  before(:each) do
    assign(:game, game)
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(Regexp.new(game.name.to_s))
    expect(rendered).to match(Regexp.new(game.description.to_s))
  end
end
