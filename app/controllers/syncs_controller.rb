class SyncsController < ApplicationController
  before_action :authenticate_user!

  def steam
    if current_user.steam_id.blank?
      redirect_to settings_show_path, alert: "Please add your Steam ID first."
      return
    end

    count = SteamSyncService.new(current_user).call
    redirect_to root_path, notice: "#{count} games synced from Steam!"
  rescue => e
    redirect_to settings_show_path, alert: "Sync failed: #{e.message}"
  end
end
