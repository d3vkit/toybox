class CreateBoards < ActiveRecord::Migration[8.1]
  def change
    create_table :boards, id: :uuid do |t|
      t.references :game, null: false, foreign_key: true, type: :uuid
      t.string :name, null: false, index: { unique: true }

      t.timestamps
    end
  end
end
