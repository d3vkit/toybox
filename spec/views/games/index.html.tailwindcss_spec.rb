require 'rails_helper'

RSpec.describe "games/index", type: :view do
  let(:board) { create(:board) }
  let(:game) { create(:game) }
  let(:game2) { create(:game) }

  before(:each) do
    assign(:board, board)
    assign(:games, [ game, game2 ])
  end

  it "renders a list of games" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(game.name.to_s)
    assert_select cell_selector, text: Regexp.new(game2.name.to_s)
    assert_select cell_selector, text: Regexp.new(game.description.to_s)
    assert_select cell_selector, text: Regexp.new(game2.description.to_s)
  end
end
