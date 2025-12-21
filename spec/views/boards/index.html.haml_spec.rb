require 'rails_helper'

RSpec.describe "boards/index", type: :view do
  let(:board) { create(:board) }
  let(:board2) { create(:board) }

  before(:each) do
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
