class CreateGames < ActiveRecord::Migration[8.1]
  def change
    create_table :games do |t|
      t.string :title
      t.string :steam_app_id
      t.string :cover_image_url
      t.string :platform

      t.timestamps
    end
  end
end
