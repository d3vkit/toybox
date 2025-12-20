require 'rails_helper'

RSpec.describe "cards/index", type: :view, pending: true do
  let(:card1) { create(:card) }
  let(:card2) { create(:card) }

  before(:each) do
    assign(:cards, [ card1, card2 ])
  end

  it "renders a list of cards" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(card1.content.to_s)
    assert_select cell_selector, text: Regexp.new(card2.content.to_s)
    assert_select cell_selector, text: Regexp.new(card1.visible.to_s)
    assert_select cell_selector, text: Regexp.new(card2.visible.to_s)
    assert_select cell_selector, text: Regexp.new(card1.order.to_s)
    assert_select cell_selector, text: Regexp.new(card2.order.to_s)
  end
end
