class CreateUserGames < ActiveRecord::Migration[8.1]
  def change
    create_table :user_games do |t|
      t.references :user, null: false, foreign_key: true
      t.references :game, null: false, foreign_key: true
      t.integer :playtime_minutes
      t.integer :status
      t.integer :rating
      t.text :review
      t.string :source

      t.timestamps
    end
  end
end
