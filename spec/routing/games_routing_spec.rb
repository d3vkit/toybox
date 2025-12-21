require "rails_helper"

RSpec.describe GamesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/boards/1/games").to route_to("games#index", board_id: "1")
    end

    it "routes to #new" do
      expect(get: "/boards/1/games/new").to route_to("games#new", board_id: "1")
    end

    it "routes to #show" do
      expect(get: "/boards/1/games/1").to route_to("games#show", board_id: "1", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/boards/1/games/1/edit").to route_to("games#edit", board_id: "1", id: "1")
    end


    it "routes to #create" do
      expect(post: "/boards/1/games").to route_to("games#create", board_id: "1")
    end

    it "routes to #update via PUT" do
      expect(put: "/boards/1/games/1").to route_to("games#update", board_id: "1", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/boards/1/games/1").to route_to("games#update", board_id: "1", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/boards/1/games/1").to route_to("games#destroy", board_id: "1", id: "1")
    end
  end
end
