class Game < ApplicationRecord
  has_many :user_games
  has_many :users, through: :user_games

  validates :title, presence: true
  validates :steam_app_id, uniqueness: true, allow_nil: true

  def library_image_url
    if steam_app_id.present?
      "https://steamcdn-a.akamaihd.net/steam/apps/#{steam_app_id}/library_600x900.jpg"
    else
      "https://placehold.co/600x900?text=No+Image"
    end
  end
end
