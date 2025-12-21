require 'rails_helper'

RSpec.describe "boards/new", type: :view do
  let(:game) { create(:game) }

  before(:each) do
    assign(:game, game)
    assign(:board, Board.new(
      name: "MyString",
      game: game
    ))
  end

  it "renders new board form" do
    render

    assert_select "form[action=?][method=?]", game_boards_path(game), "post" do
      assert_select "input[name=?]", "board[name]"
    end
  end
end
