require 'rails_helper'

RSpec.describe "games/index", type: :view do
  before(:each) do
    assign(:games, [
      Game.create!(
        name: "Name1",
        description: "MyText1"
      ),
      Game.create!(
        name: "Name2",
        description: "MyText2"
      )
    ])
  end

  it "renders a list of games" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
  end
end
