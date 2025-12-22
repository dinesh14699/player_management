class MatchesController < ApplicationController
  def new
    @match = Match.new
    @players = Player.all
  end

  def create
    @match = Match.new(match_params)
    @players = Player.all

    if @match.save
      redirect_to players_path, notice: "Match recorded"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

 def match_params
    params.require(:match).permit(:player_a_id, :player_b_id, :result)
  end  
end
