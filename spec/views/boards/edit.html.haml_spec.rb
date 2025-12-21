require 'rails_helper'

RSpec.describe "boards/edit", type: :view do
  let(:game) { create(:game) }
  let(:board) { create(:board, game: game) }

  before(:each) do
    assign(:game, game)
    assign(:board, board)
  end

  it "renders the edit board form" do
    render

    assert_select "form[action=?][method=?]", game_board_path(game, board), "post" do
      assert_select "input[name=?]", "board[name]"
    end
  end
end
