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

ActiveRecord::Schema[8.1].define(version: 2026_12_17_175742) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "event_participations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "event_id", null: false
    t.string "status", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["event_id", "user_id"], name: "index_event_participations_on_event_id_and_user_id", unique: true
    t.index ["event_id"], name: "index_event_participations_on_event_id"
    t.index ["user_id"], name: "index_event_participations_on_user_id"
  end

  create_table "event_photos", force: :cascade do |t|
    t.string "cloudinary_public_id", null: false
    t.datetime "created_at", null: false
    t.bigint "event_id", null: false
    t.integer "height"
    t.string "resource_type", default: "image", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.integer "width"
    t.index ["event_id", "created_at"], name: "index_event_photos_on_event_id_and_created_at"
    t.index ["event_id"], name: "index_event_photos_on_event_id"
    t.index ["user_id"], name: "index_event_photos_on_user_id"
  end

  create_table "events", force: :cascade do |t|
    t.decimal "average_speed_kmh", precision: 5, scale: 2
    t.datetime "created_at", null: false
    t.date "date", null: false
    t.text "description"
    t.decimal "distance_km", precision: 6, scale: 2
    t.decimal "elevation", precision: 6, scale: 2
    t.integer "estimated_duration_minutes"
    t.bigint "group_id", null: false
    t.string "regime", default: "no_drop", null: false
    t.string "ride_type", null: false
    t.bigint "route_id"
    t.string "start_location", null: false
    t.string "strava_link"
    t.time "time", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["group_id", "date", "time"], name: "index_events_on_group_id_and_date_and_time"
    t.index ["group_id", "user_id", "date"], name: "index_events_on_group_user_date_unique", unique: true
    t.index ["group_id"], name: "index_events_on_group_id"
    t.index ["route_id"], name: "index_events_on_route_id"
    t.index ["user_id"], name: "index_events_on_user_id"
  end

  create_table "group_memberships", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "group_id", null: false
    t.string "role", default: "member", null: false
    t.string "status", default: "pending", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["group_id"], name: "index_group_memberships_on_group_id"
    t.index ["user_id", "group_id"], name: "index_group_memberships_on_user_id_and_group_id", unique: true
    t.index ["user_id"], name: "index_group_memberships_on_user_id"
  end

  create_table "groups", force: :cascade do |t|
    t.string "city", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.boolean "join_requires_approval", default: true, null: false
    t.string "name", null: false
    t.boolean "public", default: true, null: false
    t.string "ride_types", default: [], array: true
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["name"], name: "index_groups_on_name", unique: true
    t.index ["slug"], name: "index_groups_on_slug", unique: true
    t.index ["user_id"], name: "index_groups_on_user_id"
  end

  create_table "post_likes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "post_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["post_id", "user_id"], name: "index_post_likes_on_post_id_and_user_id", unique: true
    t.index ["post_id"], name: "index_post_likes_on_post_id"
    t.index ["user_id"], name: "index_post_likes_on_user_id"
  end

  create_table "post_replies", force: :cascade do |t|
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.bigint "post_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["post_id"], name: "index_post_replies_on_post_id"
    t.index ["user_id"], name: "index_post_replies_on_user_id"
  end

  create_table "posts", force: :cascade do |t|
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.bigint "event_id", null: false
    t.integer "post_likes_count", default: 0, null: false
    t.integer "post_replies_count", default: 0, null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["event_id"], name: "index_posts_on_event_id"
    t.index ["user_id"], name: "index_posts_on_user_id"
  end

  create_table "routes", force: :cascade do |t|
    t.jsonb "coordinates", default: [], null: false
    t.datetime "created_at", null: false
    t.decimal "distance_km", precision: 6, scale: 2, default: "0.0"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_routes_on_user_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "city"
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "name"
    t.string "password_digest", null: false
    t.string "role", default: "user", null: false
    t.datetime "updated_at", null: false
    t.string "wahoo_access_token"
    t.string "wahoo_refresh_token"
    t.datetime "wahoo_token_expires_at"
    t.bigint "wahoo_user_id"
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
    t.index ["wahoo_user_id"], name: "index_users_on_wahoo_user_id", unique: true
  end

  add_foreign_key "event_participations", "events"
  add_foreign_key "event_participations", "users"
  add_foreign_key "event_photos", "events"
  add_foreign_key "event_photos", "users"
  add_foreign_key "events", "groups"
  add_foreign_key "events", "routes"
  add_foreign_key "events", "users"
  add_foreign_key "group_memberships", "groups"
  add_foreign_key "group_memberships", "users"
  add_foreign_key "groups", "users"
  add_foreign_key "post_likes", "posts"
  add_foreign_key "post_likes", "users"
  add_foreign_key "post_replies", "posts"
  add_foreign_key "post_replies", "users"
  add_foreign_key "posts", "events"
  add_foreign_key "posts", "users"
  add_foreign_key "routes", "users"
  add_foreign_key "sessions", "users"
end
