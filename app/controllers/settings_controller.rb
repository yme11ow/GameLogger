class SettingsController < ApplicationController
  before_action :authenticate_user!
  def show
  end

  def update
    if current_user.update(steam_id: params[:steam_id])
      redirect_to settings_show_path, notice: "Steam ID saved!"
    else
      redirect_to settings_show_path, notice: "Something went wrong."
    end
  end
end
