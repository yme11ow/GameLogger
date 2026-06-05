class UserGame < ApplicationRecord
  belongs_to :user
  belongs_to :game

  enum :status, {
    want_to_play: 0,
    playing: 1,
    completed: 2,
    dropped: 3,
    backlog: 4
  }

  validates :user_id, uniqueness: { scope: :game_id }
  validates :rating, numericality: { in: 1..5 }, allow_nil: true
end
