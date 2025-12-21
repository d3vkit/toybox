class BoardsController < ApplicationController
  before_action :set_game
  before_action :set_board, only: %i[ show edit update destroy ]

  # GET /games/:game_id/boards or /games/:game_id/boards.json
  def index
    @boards = @game.boards
  end

  # GET /games/:game_id/boards/1 or /games/:game_id/boards/1.json
  def show
  end

  # GET /games/:game_id/boards/new
  def new
    @board = @game.boards.build
  end

  # GET /games/:game_id/boards/1/edit
  def edit
  end

  # POST /games/:game_id/boards or /games/:game_id/boards.json
  def create
    @board = @game.boards.build(board_params)

    respond_to do |format|
      if @board.save
        format.html { redirect_to [ @game, @board ], notice: "Board was successfully created." }
        format.json { render :show, status: :created, location: [ @game, @board ] }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @board.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /games/:game_id/boards/1 or /games/:game_id/boards/1.json
  def update
    respond_to do |format|
      if @board.update(board_params)
        format.html { redirect_to [ @game, @board ], notice: "Board was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: [ @game, @board ] }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @board.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /games/:game_id/boards/1 or /games/:game_id/boards/1.json
  def destroy
    @board.destroy!

    respond_to do |format|
      format.html { redirect_to game_boards_path(@game), notice: "Board was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_game
      @game = Game.find(params.expect(:game_id))
    end

    def set_board
      @board = @game.boards.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def board_params
      params.expect(board: [ :name ])
    end
end
