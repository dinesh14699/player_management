class PlayersController < ApplicationController
  def index
    @players = Player.all.sort_by { |p| -p.wins }
  end

  def new
    @player = Player.new
  end

  def create
    @player = Player.new(player_params)

    if @player.save
      redirect_to players_path, notice: "Player added"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    Player.find(params[:id]).destroy
    redirect_to players_path, notice: "Player removed"
  end

  private

  def player_params
    params.require(:player).permit(:name)
  end
end
