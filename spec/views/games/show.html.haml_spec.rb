require 'rails_helper'
require 'cgi'

RSpec.describe "games/show", type: :view do
  let(:board) { create(:board) }
  let(:game) { create(:game) }

  before(:each) do
    assign(:board, board)
    assign(:game, game)
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to include(CGI.escapeHTML(game.name))
    expect(rendered).to include(CGI.escapeHTML(game.description))
  end
end
