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

ActiveRecord::Schema[8.1].define(version: 2026_05_17_023649) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "availability_submissions", force: :cascade do |t|
    t.datetime "available_from", null: false
    t.datetime "available_until", null: false
    t.datetime "created_at", null: false
    t.bigint "group_id", null: false
    t.bigint "match_cycle_id", null: false
    t.bigint "member_id", null: false
    t.datetime "submitted_at"
    t.datetime "updated_at", null: false
    t.index ["group_id"], name: "index_availability_submissions_on_group_id"
    t.index ["match_cycle_id"], name: "index_availability_submissions_on_match_cycle_id"
    t.index ["member_id"], name: "index_availability_submissions_on_member_id"
  end

  create_table "group_memberships", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "group_id", null: false
    t.bigint "member_id", null: false
    t.datetime "updated_at", null: false
    t.index ["group_id"], name: "index_group_memberships_on_group_id"
    t.index ["member_id"], name: "index_group_memberships_on_member_id"
  end

  create_table "groups", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "match_cycles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "ends_at"
    t.datetime "starts_at"
    t.string "status"
    t.datetime "updated_at", null: false
  end

  create_table "matches", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "group_id", null: false
    t.bigint "match_cycle_id", null: false
    t.string "matched_time_window"
    t.integer "matched_topic_id"
    t.integer "member_one_id"
    t.integer "member_two_id"
    t.datetime "updated_at", null: false
    t.index ["group_id"], name: "index_matches_on_group_id"
    t.index ["match_cycle_id"], name: "index_matches_on_match_cycle_id"
  end

  create_table "members", force: :cascade do |t|
    t.boolean "admin"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "submission_topics", force: :cascade do |t|
    t.bigint "availability_submission_id", null: false
    t.datetime "created_at", null: false
    t.bigint "topic_id", null: false
    t.datetime "updated_at", null: false
    t.index ["availability_submission_id"], name: "index_submission_topics_on_availability_submission_id"
    t.index ["topic_id"], name: "index_submission_topics_on_topic_id"
  end

  create_table "topics", force: :cascade do |t|
    t.boolean "active"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "availability_submissions", "groups"
  add_foreign_key "availability_submissions", "match_cycles"
  add_foreign_key "availability_submissions", "members"
  add_foreign_key "group_memberships", "groups"
  add_foreign_key "group_memberships", "members"
  add_foreign_key "matches", "groups"
  add_foreign_key "matches", "match_cycles"
  add_foreign_key "submission_topics", "availability_submissions"
  add_foreign_key "submission_topics", "topics"
end
