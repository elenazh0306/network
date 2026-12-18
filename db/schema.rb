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

ActiveRecord::Schema[8.1].define(version: 2026_12_18_065633) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "common_dates", force: :cascade do |t|
    t.string "name"
    t.date "date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "contact_common_dates", force: :cascade do |t|
    t.bigint "contact_id", null: false
    t.bigint "common_date_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["common_date_id"], name: "index_contact_common_dates_on_common_date_id"
    t.index ["contact_id"], name: "index_contact_common_dates_on_contact_id"
  end

  create_table "contact_interests", force: :cascade do |t|
    t.bigint "contact_id", null: false
    t.bigint "interest_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["contact_id"], name: "index_contact_interests_on_contact_id"
    t.index ["interest_id"], name: "index_contact_interests_on_interest_id"
  end

  create_table "contacts", force: :cascade do |t|
    t.string "name"
    t.string "company"
    t.string "job_position"
    t.text "comments"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "place_of_birth"
    t.string "place_of_living"
    t.string "means_of_contact"
    t.string "insta"
    t.string "fb"
    t.string "linkedin"
  end

  create_table "interests", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "special_dates", force: :cascade do |t|
    t.string "name"
    t.date "date"
    t.bigint "contact_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["contact_id"], name: "index_special_dates_on_contact_id"
  end

  add_foreign_key "contact_common_dates", "common_dates"
  add_foreign_key "contact_common_dates", "contacts"
  add_foreign_key "contact_interests", "contacts"
  add_foreign_key "contact_interests", "interests"
  add_foreign_key "special_dates", "contacts"
end
