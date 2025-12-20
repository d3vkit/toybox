require 'rails_helper'

RSpec.describe "cards/new", type: :view do
  let(:card) { build(:card) }

  before(:each) do
    assign(:card, card)
  end

  it "renders new card form" do
    render

    assert_select "form[action=?][method=?]", cards_path, "post" do
      assert_select "input[name=?]", "card[board_id]"
      assert_select "textarea[name=?]", "card[content]"
      assert_select "input[name=?]", "card[visible]"
      assert_select "input[name=?]", "card[order]"
    end
  end
end
