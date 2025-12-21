require 'rails_helper'

RSpec.describe "boards/index", type: :view do
  let(:game) { create(:game) }
  let(:board) { create(:board, game: game) }
  let(:board2) { create(:board, game: game) }

  before(:each) do
    assign(:game, game)
    assign(:boards, [
      board,
      board2
    ])
  end

  it "renders a list of boards" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(board.name)
    assert_select cell_selector, text: Regexp.new(board2.name)
  end
end
