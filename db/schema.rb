# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source of Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of the migrations.
#
# Example:
#
#   ActiveRecord::Schema[7.1].define(version: 2024_01_01_000003) do
#     create_table "categories", force: :cascade do |t|
#       t.bigint "user_id", null: false
#       t.string "name", null: false
#       t.string "color", null: false
#       t.datetime "created_at", null: false
#       t.datetime "updated_at", null: false
#       t.index ["user_id", "name"], name: "index_categories_on_user_id_and_name", unique: true
#       t.index ["user_id"], name: "index_categories_on_user_id"
#     end
#
#     create_table "transactions", force: :cascade do |t|
#       t.bigint "user_id", null: false
#       t.bigint "category_id"
#       t.decimal "amount", precision: 10, scale: 2, null: false
#       t.string "transaction_type", null: false
#       t.string "description", null: false
#       t.date "date", null: false
#       t.datetime "created_at", null: false
#       t.datetime "updated_at", null: false
#       t.index ["user_id", "date"], name: "index_transactions_on_user_id_and_date"
#       t.index ["user_id", "transaction_type"], name: "index_transactions_on_user_id_and_transaction_type"
#       t.index ["user_id"], name: "index_transactions_on_user_id"
#       t.index ["category_id"], name: "index_transactions_on_category_id"
#     end
#
#     create_table "users", force: :cascade do |t|
#       t.string "email", null: false
#       t.string "password_digest", null: false
#       t.string "name"
#       t.datetime "created_at", null: false
#       t.datetime "updated_at", null: false
#       t.index ["email"], name: "index_users_on_email", unique: true
#     end
#
#     add_foreign_key "categories", "users"
#     add_foreign_key "transactions", "categories"
#     add_foreign_key "transactions", "users"
#   end

