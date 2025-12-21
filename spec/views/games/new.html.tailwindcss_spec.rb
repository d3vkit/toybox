require 'rails_helper'

RSpec.describe "games/new", type: :view do
  let(:board) { create(:board) }

  before(:each) do
    assign(:board, board)
    assign(:game, Game.new(
      name: "MyString",
      description: "MyText"
    ))
  end

  it "renders new game form" do
    render

    assert_select "form[action=?][method=?]", board_games_path(board), "post" do
      assert_select "input[name=?]", "game[name]"

      assert_select "textarea[name=?]", "game[description]"
    end
  end
end
