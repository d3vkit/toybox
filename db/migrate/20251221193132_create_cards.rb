class CreateCards < ActiveRecord::Migration[8.1]
  def change
    create_table :cards, id: :uuid do |t|
      t.references :board, null: false, foreign_key: true, type: :uuid
      t.text :content, null: false
      t.boolean :visible, default: true, null: false
      t.integer :order, null: false, default: 0

      t.timestamps
    end
  end
end
