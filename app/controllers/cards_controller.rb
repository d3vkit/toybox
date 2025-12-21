class CardsController < ApplicationController
  before_action :set_game
  before_action :set_board
  before_action :set_card, only: %i[ show update destroy ]

  # GET /games/:game_id/boards/:board_id/cards.json
  def index
    @cards = @board.cards
    render json: @cards
  end

  # GET /games/:game_id/boards/:board_id/cards/1.json
  def show
    render json: @card
  end

  # POST /games/:game_id/boards/:board_id/cards.json
  def create
    @card = @board.cards.build(card_params)

    if @card.save
      render json: @card, status: :created, location: [ @game, @board, @card ]
    else
      render json: @card.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /games/:game_id/boards/:board_id/cards/1.json
  def update
    if @card.update(card_params)
      render json: @card, status: :ok
    else
      render json: @card.errors, status: :unprocessable_content
    end
  end

  # DELETE /games/:game_id/boards/:board_id/cards/1.json
  def destroy
    @card.destroy!
    head :no_content
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_game
      @game = Game.find(params.expect(:game_id))
    end

    def set_board
      @board = @game.boards.find(params.expect(:board_id))
    end

    def set_card
      @card = @board.cards.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def card_params
      params.expect(card: [ :content, :visible, :order ])
    end
end
