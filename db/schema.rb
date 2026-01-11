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

ActiveRecord::Schema[8.1].define(version: 2026_01_06_140748) do
  create_table "exercises", force: :cascade do |t|
    t.integer "calories_burned"
    t.string "category"
    t.datetime "created_at", null: false
    t.integer "duration"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "foods", force: :cascade do |t|
    t.integer "calories"
    t.decimal "carbs"
    t.datetime "created_at", null: false
    t.decimal "fat"
    t.decimal "fiber"
    t.string "name"
    t.decimal "protein"
    t.datetime "updated_at", null: false
  end

  create_table "meals", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date"
    t.integer "food_id", null: false
    t.string "meal_type"
    t.decimal "quantity"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["food_id"], name: "index_meals_on_food_id"
    t.index ["user_id"], name: "index_meals_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.string "password_digest"
    t.datetime "updated_at", null: false
  end

  create_table "workouts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date"
    t.integer "duration"
    t.integer "exercise_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["exercise_id"], name: "index_workouts_on_exercise_id"
    t.index ["user_id"], name: "index_workouts_on_user_id"
  end

  add_foreign_key "meals", "foods"
  add_foreign_key "meals", "users"
  add_foreign_key "workouts", "exercises"
  add_foreign_key "workouts", "users"
end
