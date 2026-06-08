class GamesController < ApplicationController
  before_action :authenticate_user!
  def index
    @user_games = current_user.user_games.includes(:game).order("games.title")
  end

  def show
    @user_game = current_user.user_games.includes(:game).find_by!(game_id: params[:id])
    @game = @user_game.game
  end

  def update
    @user_game = current_user.user_games.find_by!(game_id: params[:id])

    if @user_game.update(user_game_params)
      redirect_to game_path(params[:id]), notice: "Updated!"
    else
      redirect_to game_path(params[:id]), alert: "Something went wrong"
    end
  end

  private

  def user_game_params
    params.require(:user_game).permit(:status, :rating, :review)
  end
end
