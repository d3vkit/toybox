require 'rails_helper'

RSpec.describe "boards/show", type: :view do
  let(:game) { create(:game) }
  let(:board) { create(:board, game: game) }

  before(:each) do
    assign(:game, game)
    assign(:board, board)
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(Regexp.new(board.name.to_s))
  end
end
