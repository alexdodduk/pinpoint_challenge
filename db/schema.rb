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

ActiveRecord::Schema[8.0].define(version: 2026_03_25_171554) do
  create_table "candidates", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "interviews", force: :cascade do |t|
    t.date "date"
    t.integer "role_id", null: false
    t.integer "candidate_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["candidate_id"], name: "index_interviews_on_candidate_id"
    t.index ["role_id"], name: "index_interviews_on_role_id"
  end

  create_table "mentions", force: :cascade do |t|
    t.integer "skill_id", null: false
    t.integer "transcript_id", null: false
    t.string "sentiment"
    t.text "excerpt"
    t.text "reasoning"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["skill_id"], name: "index_mentions_on_skill_id"
    t.index ["transcript_id"], name: "index_mentions_on_transcript_id"
  end

  create_table "roles", force: :cascade do |t|
    t.string "name"
    t.string "location"
    t.string "department"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "skills", force: :cascade do |t|
    t.text "description"
    t.integer "role_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id"], name: "index_skills_on_role_id"
  end

  create_table "transcripts", force: :cascade do |t|
    t.text "body"
    t.integer "interview_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["interview_id"], name: "index_transcripts_on_interview_id"
  end

  add_foreign_key "interviews", "candidates"
  add_foreign_key "interviews", "roles"
  add_foreign_key "mentions", "skills"
  add_foreign_key "mentions", "transcripts"
  add_foreign_key "skills", "roles"
  add_foreign_key "transcripts", "interviews"
end
