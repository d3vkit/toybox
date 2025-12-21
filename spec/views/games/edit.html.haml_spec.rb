require 'rails_helper'

RSpec.describe "games/edit", type: :view do
  let(:board) { create(:board) }
  let(:game) { create(:game) }

  before(:each) do
    assign(:board, board)
    assign(:game, game)
  end

  it "renders the edit game form" do
    render

    assert_select "form[action=?][method=?]", board_game_path(board, game), "post" do
      assert_select "input[name=?]", "game[name]"

      assert_select "textarea[name=?]", "game[description]"
    end
  end
end
