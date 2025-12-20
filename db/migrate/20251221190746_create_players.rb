class CreatePlayers < ActiveRecord::Migration[8.1]
  def change
    create_table :players, id: :uuid do |t|
      t.references :board, null: false, foreign_key: true, type: :uuid
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.boolean :host

      t.timestamps
    end
  end
end
