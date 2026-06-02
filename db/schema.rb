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

ActiveRecord::Schema[8.1].define(version: 2026_05_25_113552) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "assets", force: :cascade do |t|
    t.string "asset_code"
    t.string "asset_name"
    t.string "category"
    t.datetime "created_at", null: false
    t.string "organization_id"
    t.string "sub_category"
    t.datetime "updated_at", null: false
  end

  create_table "fleets", force: :cascade do |t|
    t.string "assigned_driver"
    t.datetime "created_at", null: false
    t.string "insurance_expiry_date"
    t.string "license_plate_number"
    t.string "operational_role"
    t.string "organization_id"
    t.string "pollution_under_control"
    t.datetime "updated_at", null: false
    t.string "vehicle_model"
    t.string "vehicle_type"
    t.string "warehouse_hub"
    t.string "weight_capacity"
  end

  create_table "orders", force: :cascade do |t|
    t.string "client_name"
    t.datetime "created_at", null: false
    t.string "delivery_address"
    t.string "delivery_city"
    t.string "delivery_country"
    t.string "delivery_pincode"
    t.string "delivery_state"
    t.string "distance"
    t.string "item_description"
    t.string "order_date"
    t.string "order_value"
    t.integer "organization_id"
    t.string "payment_term"
    t.string "pickup_address"
    t.string "pickup_city"
    t.string "pickup_country"
    t.string "pickup_pincode"
    t.string "pickup_state"
    t.string "priority"
    t.string "product_category"
    t.string "quantity"
    t.string "service_type"
    t.string "total_weight"
    t.datetime "updated_at", null: false
  end

  create_table "organizations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "currency_preference"
    t.string "entity_name"
    t.string "location"
    t.string "operational_capacity"
    t.string "tax_identification"
    t.datetime "updated_at", null: false
  end

  create_table "shipments", force: :cascade do |t|
    t.jsonb "checkpoints"
    t.datetime "created_at", null: false
    t.bigint "fleet_id", null: false
    t.bigint "order_id", null: false
    t.bigint "organization_id", null: false
    t.string "shipment_type"
    t.string "total_loaded_weight"
    t.datetime "updated_at", null: false
    t.index ["fleet_id"], name: "index_shipments_on_fleet_id"
    t.index ["order_id"], name: "index_shipments_on_order_id"
    t.index ["organization_id"], name: "index_shipments_on_organization_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "address"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "mobile_number"
    t.string "name"
    t.bigint "organization_id", null: false
    t.string "password_digest"
    t.integer "role"
    t.string "system_status"
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_users_on_organization_id"
  end

  add_foreign_key "shipments", "fleets"
  add_foreign_key "shipments", "orders"
  add_foreign_key "shipments", "organizations"
  add_foreign_key "users", "organizations"
end
