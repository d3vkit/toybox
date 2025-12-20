require 'rails_helper'

RSpec.describe "boards/show", type: :view do
  let(:board) { create(:board) }

  before(:each) do
    assign(:board, board)
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(Regexp.new(board.name.to_s))
  end
end
