class CreateGames < ActiveRecord::Migration[8.1]
  def change
    create_table :games, id: :uuid do |t|
      t.string :name, null: false, index: { unique: true }
      t.text :description, null: false

      t.timestamps
    end
  end
end
