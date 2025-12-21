# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_12_21_193132) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pgcrypto"

  create_table "boards", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.uuid "game_id", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index [ "game_id" ], name: "index_boards_on_game_id"
    t.index [ "name" ], name: "index_boards_on_name", unique: true
  end

  create_table "cards", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "board_id", null: false
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.integer "order", default: 0, null: false
    t.datetime "updated_at", null: false
    t.boolean "visible", default: true, null: false
    t.index [ "board_id" ], name: "index_cards_on_board_id"
  end

  create_table "games", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description", null: false
    t.string "name", null: false
    t.boolean "published", default: false, null: false
    t.datetime "updated_at", null: false
    t.index [ "name" ], name: "index_games_on_name", unique: true
    t.index [ "published" ], name: "index_games_on_published"
  end

  create_table "players", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "board_id", null: false
    t.datetime "created_at", null: false
    t.boolean "host"
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index [ "board_id" ], name: "index_players_on_board_id"
    t.index [ "user_id" ], name: "index_players_on_user_id"
  end

  create_table "users", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "confirmation_token", limit: 128
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "encrypted_password", limit: 128, null: false
    t.string "remember_token", limit: 128, null: false
    t.datetime "updated_at", null: false
    t.string "username", null: false
    t.index [ "confirmation_token" ], name: "index_users_on_confirmation_token", unique: true
    t.index [ "email" ], name: "index_users_on_email", unique: true
    t.index [ "remember_token" ], name: "index_users_on_remember_token", unique: true
    t.index [ "username" ], name: "index_users_on_username", unique: true
  end

  add_foreign_key "boards", "games"
  add_foreign_key "cards", "boards"
  add_foreign_key "players", "boards"
  add_foreign_key "players", "users"
end
