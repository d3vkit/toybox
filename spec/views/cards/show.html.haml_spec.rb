require 'rails_helper'

RSpec.describe "cards/show", type: :view do
  let(:card) { create(:card) }
  before(:each) do
    assign(:card, card)
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(Regexp.new(card.content.to_s))
    expect(rendered).to match(Regexp.new(card.visible.to_s))
    expect(rendered).to match(Regexp.new(card.order.to_s))
  end
end
