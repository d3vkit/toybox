class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users, id: :uuid do |t|
      t.string :username, null: false, index: { unique: true }
      t.string :email, null: false, index: { unique: true }
      t.string :encrypted_password, limit: 128, null: false
      t.string :confirmation_token, limit: 128, index: { unique: true }
      t.string :remember_token, limit: 128, null: false, index: { unique: true }

      t.timestamps null: false
    end
  end
end
