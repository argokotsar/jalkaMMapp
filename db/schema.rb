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

ActiveRecord::Schema[8.1].define(version: 2026_06_02_083628) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "champion_predictions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "prediction_set_id", null: false
    t.bigint "team_id", null: false
    t.datetime "updated_at", null: false
    t.index ["prediction_set_id"], name: "index_champion_predictions_on_prediction_set_id", unique: true
    t.index ["team_id"], name: "index_champion_predictions_on_team_id"
  end

  create_table "group_predictions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "group_label", null: false
    t.jsonb "positions", default: [], null: false
    t.bigint "prediction_set_id", null: false
    t.boolean "third_place_qualifier", default: false, null: false
    t.datetime "updated_at", null: false
    t.index ["prediction_set_id", "group_label"], name: "index_group_predictions_on_prediction_set_id_and_group_label", unique: true
    t.index ["prediction_set_id"], name: "index_group_predictions_on_prediction_set_id"
  end

  create_table "knockout_predictions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "match_id", null: false
    t.bigint "prediction_set_id", null: false
    t.datetime "updated_at", null: false
    t.string "win_method"
    t.bigint "winner_id", null: false
    t.index ["match_id"], name: "index_knockout_predictions_on_match_id"
    t.index ["prediction_set_id", "match_id"], name: "index_knockout_predictions_on_prediction_set_id_and_match_id", unique: true
    t.index ["prediction_set_id"], name: "index_knockout_predictions_on_prediction_set_id"
    t.index ["winner_id"], name: "index_knockout_predictions_on_winner_id"
  end

  create_table "leagues", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "invite_token", null: false
    t.datetime "lock_at"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["invite_token"], name: "index_leagues_on_invite_token", unique: true
  end

  create_table "matches", force: :cascade do |t|
    t.string "away_slot"
    t.bigint "away_team_id"
    t.datetime "created_at", null: false
    t.integer "fifa_number", null: false
    t.string "group_label"
    t.string "home_slot"
    t.bigint "home_team_id"
    t.datetime "kickoff_at"
    t.string "stage", null: false
    t.datetime "updated_at", null: false
    t.string "venue"
    t.index ["away_team_id"], name: "index_matches_on_away_team_id"
    t.index ["fifa_number"], name: "index_matches_on_fifa_number", unique: true
    t.index ["home_team_id"], name: "index_matches_on_home_team_id"
    t.index ["stage", "kickoff_at"], name: "index_matches_on_stage_and_kickoff_at"
  end

  create_table "memberships", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "league_id", null: false
    t.string "role", default: "player", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["league_id"], name: "index_memberships_on_league_id"
    t.index ["user_id", "league_id"], name: "index_memberships_on_user_id_and_league_id", unique: true
    t.index ["user_id"], name: "index_memberships_on_user_id"
  end

  create_table "prediction_sets", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "league_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["league_id"], name: "index_prediction_sets_on_league_id"
    t.index ["user_id", "league_id"], name: "index_prediction_sets_on_user_id_and_league_id", unique: true
    t.index ["user_id"], name: "index_prediction_sets_on_user_id"
  end

  create_table "results", force: :cascade do |t|
    t.integer "away_score"
    t.datetime "created_at", null: false
    t.boolean "final", default: false, null: false
    t.integer "home_score"
    t.bigint "match_id", null: false
    t.string "source", default: "manual", null: false
    t.datetime "updated_at", null: false
    t.string "win_method", default: "regular_time", null: false
    t.bigint "winner_id"
    t.index ["match_id"], name: "index_results_on_match_id", unique: true
    t.index ["winner_id"], name: "index_results_on_winner_id"
  end

  create_table "score_entries", force: :cascade do |t|
    t.string "category", null: false
    t.datetime "created_at", null: false
    t.jsonb "details", default: {}, null: false
    t.integer "points", default: 0, null: false
    t.bigint "prediction_set_id", null: false
    t.datetime "updated_at", null: false
    t.index ["prediction_set_id", "category"], name: "index_score_entries_on_prediction_set_id_and_category"
    t.index ["prediction_set_id"], name: "index_score_entries_on_prediction_set_id"
  end

  create_table "teams", force: :cascade do |t|
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "group_label", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_teams_on_code", unique: true
    t.index ["group_label", "name"], name: "index_teams_on_group_label_and_name"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false, null: false
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "champion_predictions", "prediction_sets"
  add_foreign_key "champion_predictions", "teams"
  add_foreign_key "group_predictions", "prediction_sets"
  add_foreign_key "knockout_predictions", "matches"
  add_foreign_key "knockout_predictions", "prediction_sets"
  add_foreign_key "knockout_predictions", "teams", column: "winner_id"
  add_foreign_key "matches", "teams", column: "away_team_id"
  add_foreign_key "matches", "teams", column: "home_team_id"
  add_foreign_key "memberships", "leagues"
  add_foreign_key "memberships", "users"
  add_foreign_key "prediction_sets", "leagues"
  add_foreign_key "prediction_sets", "users"
  add_foreign_key "results", "matches"
  add_foreign_key "results", "teams", column: "winner_id"
  add_foreign_key "score_entries", "prediction_sets"
end
