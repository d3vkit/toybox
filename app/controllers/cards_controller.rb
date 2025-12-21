class CardsController < ApplicationController
  before_action :set_board
  before_action :set_card, only: %i[ show edit update destroy ]

  # GET /boards/:board_id/cards or /boards/:board_id/cards.json
  def index
    @cards = @board.cards
  end

  # GET /boards/:board_id/cards/1 or /boards/:board_id/cards/1.json
  def show
  end

  # GET /boards/:board_id/cards/new
  def new
    @card = @board.cards.build
  end

  # GET /boards/:board_id/cards/1/edit
  def edit
  end

  # POST /boards/:board_id/cards or /boards/:board_id/cards.json
  def create
    @card = @board.cards.build(card_params)

    respond_to do |format|
      if @card.save
        format.html { redirect_to [ @board, @card ], notice: "Card was successfully created." }
        format.json { render :show, status: :created, location: [ @board, @card ] }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @card.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /boards/:board_id/cards/1 or /boards/:board_id/cards/1.json
  def update
    respond_to do |format|
      if @card.update(card_params)
        format.html { redirect_to [ @board, @card ], notice: "Card was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: [ @board, @card ] }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @card.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /boards/:board_id/cards/1 or /boards/:board_id/cards/1.json
  def destroy
    @card.destroy!

    respond_to do |format|
      format.html { redirect_to board_cards_path(@board), notice: "Card was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_board
      @board = Board.find(params.expect(:board_id))
    end

    def set_card
      @card = @board.cards.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def card_params
      params.expect(card: [ :content, :visible, :order ])
    end
end
