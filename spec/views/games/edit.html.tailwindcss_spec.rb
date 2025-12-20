require 'rails_helper'

RSpec.describe "games/edit", type: :view do
  let(:game) {
    Game.create!(
      name: "MyString",
      description: "MyText"
    )
  }

  before(:each) do
    assign(:game, game)
  end

  it "renders the edit game form" do
    render

    assert_select "form[action=?][method=?]", game_path(game), "post" do
      assert_select "input[name=?]", "game[name]"

      assert_select "textarea[name=?]", "game[description]"
    end
  end
end
