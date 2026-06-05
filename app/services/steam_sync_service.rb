require "net/http"
require "json"

class SteamSyncService
  BASE_URL = "http://api.steampowered.com/IPlayerService/GetOwnedGames/v0001/"

  def initialize(user)
    @user = user
    @api_key = Rails.application.credentials.steam_api_key
  end

  def call
    raw_games = fetch_games
    return 0 if raw_games.empty?

    raw_games.each do |data|
      game = Game.find_or_create_by(steam_app_id: data["appid"].to_s) do |g|
        g.title = data["name"]
        g.cover_image_url = cover_url(data)
        g.platform = "steam"
      end

      UserGame.find_or_create_by(user: @user, game: game) do |ug|
        ug.playtime_minutes = data["playtime_forever"]
        ug.source = "steam"
        ug.status = :backlog
      end
    end

    raw_games.count
  end

  private

  def fetch_games
    uri = URI(BASE_URL)
    uri.query = URI.encode_www_form(
      key: @api_key,
      steamid: @user.steam_id,
      include_appinfo: 1,
      include_played_free_games: 1,
      format: "json"
    )

    response = Net::HTTP.get(uri)
    JSON.parse(response).dig("response", "games") || []
  end

  def cover_url(data)
    "https://media.steampowered.com/steamcommunity/public/images/apps/#{data['appid']}/#{data['img_icon_url']}.jpg"
  end
end
