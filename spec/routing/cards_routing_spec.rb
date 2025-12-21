require "rails_helper"

RSpec.describe CardsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/games/1/boards/1/cards").to route_to("cards#index", game_id: "1", board_id: "1")
    end

    it "routes to #new" do
      expect(get: "/games/1/boards/1/cards/new").to route_to("cards#new", game_id: "1", board_id: "1")
    end

    it "routes to #show" do
      expect(get: "/games/1/boards/1/cards/1").to route_to("cards#show", game_id: "1", board_id: "1", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/games/1/boards/1/cards/1/edit").to route_to("cards#edit", game_id: "1", board_id: "1", id: "1")
    end


    it "routes to #create" do
      expect(post: "/games/1/boards/1/cards").to route_to("cards#create", game_id: "1", board_id: "1")
    end

    it "routes to #update via PUT" do
      expect(put: "/games/1/boards/1/cards/1").to route_to("cards#update", game_id: "1", board_id: "1", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/games/1/boards/1/cards/1").to route_to("cards#update", game_id: "1", board_id: "1", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/games/1/boards/1/cards/1").to route_to("cards#destroy", game_id: "1", board_id: "1", id: "1")
    end
  end
end
