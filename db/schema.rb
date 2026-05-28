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

ActiveRecord::Schema[8.1].define(version: 2026_05_28_123743) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "account_memberships", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.datetime "created_at", null: false
    t.integer "role", default: 0, null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["account_id", "user_id"], name: "index_account_memberships_on_account_id_and_user_id", unique: true
    t.index ["account_id"], name: "index_account_memberships_on_account_id"
    t.index ["user_id"], name: "index_account_memberships_on_user_id"
  end

  create_table "accounts", force: :cascade do |t|
    t.string "contact_email"
    t.string "contact_phone"
    t.datetime "created_at", null: false
    t.string "legal_name"
    t.string "name", null: false
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "inspection_items", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.integer "condition", default: 1, null: false
    t.datetime "created_at", null: false
    t.bigint "inspection_report_id", null: false
    t.bigint "inventory_item_id"
    t.string "name", null: false
    t.text "notes"
    t.integer "quantity", default: 1, null: false
    t.text "renter_notes"
    t.integer "renter_response", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["account_id", "renter_response"], name: "index_inspection_items_on_account_id_and_renter_response"
    t.index ["account_id"], name: "index_inspection_items_on_account_id"
    t.index ["inspection_report_id"], name: "index_inspection_items_on_inspection_report_id"
    t.index ["inventory_item_id"], name: "index_inspection_items_on_inventory_item_id"
  end

  create_table "inspection_reports", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.string "approval_ip"
    t.datetime "approved_at"
    t.string "approved_by_name"
    t.datetime "created_at", null: false
    t.bigint "lease_id", null: false
    t.text "owner_notes"
    t.bigint "renter_id", null: false
    t.text "renter_notes"
    t.integer "report_type", default: 0, null: false
    t.text "signature"
    t.integer "status", default: 0, null: false
    t.bigint "unit_id", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id", "status"], name: "index_inspection_reports_on_account_id_and_status"
    t.index ["account_id"], name: "index_inspection_reports_on_account_id"
    t.index ["lease_id", "report_type"], name: "index_inspection_reports_on_lease_id_and_report_type"
    t.index ["lease_id"], name: "index_inspection_reports_on_lease_id"
    t.index ["renter_id"], name: "index_inspection_reports_on_renter_id"
    t.index ["unit_id"], name: "index_inspection_reports_on_unit_id"
  end

  create_table "inventory_items", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.integer "category", default: 6, null: false
    t.integer "condition", default: 1, null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.text "notes"
    t.boolean "owner_responsibility", default: true, null: false
    t.integer "quantity", default: 1, null: false
    t.bigint "room_id", null: false
    t.bigint "unit_id", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id", "name"], name: "index_inventory_items_on_account_id_and_name"
    t.index ["account_id"], name: "index_inventory_items_on_account_id"
    t.index ["room_id", "category"], name: "index_inventory_items_on_room_id_and_category"
    t.index ["room_id"], name: "index_inventory_items_on_room_id"
    t.index ["unit_id"], name: "index_inventory_items_on_unit_id"
  end

  create_table "invoice_items", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.decimal "amount", precision: 12, scale: 2, null: false
    t.datetime "created_at", null: false
    t.string "description", null: false
    t.bigint "invoice_id", null: false
    t.decimal "quantity", precision: 10, scale: 2, default: "1.0", null: false
    t.bigint "source_id"
    t.string "source_type"
    t.datetime "updated_at", null: false
    t.index ["account_id"], name: "index_invoice_items_on_account_id"
    t.index ["invoice_id"], name: "index_invoice_items_on_invoice_id"
    t.index ["source_type", "source_id"], name: "index_invoice_items_on_source_type_and_source_id"
  end

  create_table "invoices", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.datetime "created_at", null: false
    t.date "due_date", null: false
    t.bigint "lease_id", null: false
    t.string "number", null: false
    t.date "period_end"
    t.date "period_start"
    t.bigint "renter_id", null: false
    t.integer "status", default: 0, null: false
    t.decimal "subtotal", precision: 12, scale: 2, default: "0.0", null: false
    t.decimal "total", precision: 12, scale: 2, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id", "number"], name: "index_invoices_on_account_id_and_number", unique: true
    t.index ["account_id", "status"], name: "index_invoices_on_account_id_and_status"
    t.index ["account_id"], name: "index_invoices_on_account_id"
    t.index ["lease_id"], name: "index_invoices_on_lease_id"
    t.index ["renter_id", "due_date"], name: "index_invoices_on_renter_id_and_due_date"
    t.index ["renter_id"], name: "index_invoices_on_renter_id"
  end

  create_table "leases", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.integer "billing_cycle", default: 0, null: false
    t.datetime "created_at", null: false
    t.decimal "deposit_amount", precision: 12, scale: 2
    t.date "end_date"
    t.decimal "rent_amount", precision: 12, scale: 2, null: false
    t.bigint "renter_id", null: false
    t.date "start_date", null: false
    t.integer "status", default: 0, null: false
    t.text "terms"
    t.bigint "unit_id", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id", "status"], name: "index_leases_on_account_id_and_status"
    t.index ["account_id"], name: "index_leases_on_account_id"
    t.index ["renter_id", "status"], name: "index_leases_on_renter_id_and_status"
    t.index ["renter_id"], name: "index_leases_on_renter_id"
    t.index ["unit_id", "status"], name: "index_leases_on_unit_id_and_status"
    t.index ["unit_id"], name: "index_leases_on_unit_id"
  end

  create_table "maintenance_requests", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.integer "category", default: 6, null: false
    t.boolean "chargeable", default: false, null: false
    t.datetime "created_at", null: false
    t.text "description", null: false
    t.decimal "estimated_amount", precision: 12, scale: 2
    t.decimal "final_amount", precision: 12, scale: 2
    t.bigint "lease_id"
    t.text "owner_notes"
    t.integer "priority", default: 1, null: false
    t.bigint "renter_id"
    t.datetime "resolved_at"
    t.integer "status", default: 0, null: false
    t.string "title", null: false
    t.bigint "unit_id", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id", "status"], name: "index_maintenance_requests_on_account_id_and_status"
    t.index ["account_id"], name: "index_maintenance_requests_on_account_id"
    t.index ["lease_id"], name: "index_maintenance_requests_on_lease_id"
    t.index ["renter_id"], name: "index_maintenance_requests_on_renter_id"
    t.index ["unit_id", "status"], name: "index_maintenance_requests_on_unit_id_and_status"
    t.index ["unit_id"], name: "index_maintenance_requests_on_unit_id"
  end

  create_table "payments", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.decimal "amount", precision: 12, scale: 2, null: false
    t.datetime "created_at", null: false
    t.bigint "invoice_id", null: false
    t.text "notes"
    t.datetime "paid_at", null: false
    t.integer "payment_method", default: 0, null: false
    t.string "reference_number"
    t.datetime "updated_at", null: false
    t.index ["account_id", "paid_at"], name: "index_payments_on_account_id_and_paid_at"
    t.index ["account_id"], name: "index_payments_on_account_id"
    t.index ["invoice_id"], name: "index_payments_on_invoice_id"
  end

  create_table "properties", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.string "address_line1"
    t.string "address_line2"
    t.string "city"
    t.string "country"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.text "notes"
    t.string "postal_code"
    t.integer "property_type", default: 0, null: false
    t.string "state"
    t.datetime "updated_at", null: false
    t.index ["account_id", "name"], name: "index_properties_on_account_id_and_name"
    t.index ["account_id"], name: "index_properties_on_account_id"
  end

  create_table "renters", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.datetime "created_at", null: false
    t.string "email"
    t.string "emergency_contact_name"
    t.string "emergency_contact_phone"
    t.string "full_name", null: false
    t.text "notes"
    t.string "phone"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["account_id", "full_name"], name: "index_renters_on_account_id_and_full_name"
    t.index ["account_id", "phone"], name: "index_renters_on_account_id_and_phone"
    t.index ["account_id"], name: "index_renters_on_account_id"
  end

  create_table "rooms", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.text "notes"
    t.integer "room_type", default: 7, null: false
    t.bigint "unit_id", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id"], name: "index_rooms_on_account_id"
    t.index ["unit_id", "name"], name: "index_rooms_on_unit_id_and_name"
    t.index ["unit_id"], name: "index_rooms_on_unit_id"
  end

  create_table "service_charges", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.boolean "active", default: true, null: false
    t.decimal "amount", precision: 12, scale: 2, null: false
    t.integer "charge_type", default: 3, null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.date "ends_on"
    t.bigint "lease_id"
    t.string "name", null: false
    t.date "starts_on"
    t.bigint "unit_id"
    t.datetime "updated_at", null: false
    t.index ["account_id", "active"], name: "index_service_charges_on_account_id_and_active"
    t.index ["account_id"], name: "index_service_charges_on_account_id"
    t.index ["lease_id", "charge_type"], name: "index_service_charges_on_lease_id_and_charge_type"
    t.index ["lease_id"], name: "index_service_charges_on_lease_id"
    t.index ["unit_id"], name: "index_service_charges_on_unit_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "units", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.decimal "area_sq_ft", precision: 12, scale: 2
    t.integer "bathrooms"
    t.integer "bedrooms"
    t.datetime "created_at", null: false
    t.string "floor"
    t.string "name", null: false
    t.text "notes"
    t.bigint "property_id", null: false
    t.decimal "rent_amount", precision: 12, scale: 2
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["account_id", "status"], name: "index_units_on_account_id_and_status"
    t.index ["account_id"], name: "index_units_on_account_id"
    t.index ["property_id", "name"], name: "index_units_on_property_id_and_name"
    t.index ["property_id"], name: "index_units_on_property_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "full_name", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "account_memberships", "accounts"
  add_foreign_key "account_memberships", "users"
  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "inspection_items", "accounts"
  add_foreign_key "inspection_items", "inspection_reports"
  add_foreign_key "inspection_items", "inventory_items"
  add_foreign_key "inspection_reports", "accounts"
  add_foreign_key "inspection_reports", "leases"
  add_foreign_key "inspection_reports", "renters"
  add_foreign_key "inspection_reports", "units"
  add_foreign_key "inventory_items", "accounts"
  add_foreign_key "inventory_items", "rooms"
  add_foreign_key "inventory_items", "units"
  add_foreign_key "invoice_items", "accounts"
  add_foreign_key "invoice_items", "invoices"
  add_foreign_key "invoices", "accounts"
  add_foreign_key "invoices", "leases"
  add_foreign_key "invoices", "renters"
  add_foreign_key "leases", "accounts"
  add_foreign_key "leases", "renters"
  add_foreign_key "leases", "units"
  add_foreign_key "maintenance_requests", "accounts"
  add_foreign_key "maintenance_requests", "leases"
  add_foreign_key "maintenance_requests", "renters"
  add_foreign_key "maintenance_requests", "units"
  add_foreign_key "payments", "accounts"
  add_foreign_key "payments", "invoices"
  add_foreign_key "properties", "accounts"
  add_foreign_key "renters", "accounts"
  add_foreign_key "rooms", "accounts"
  add_foreign_key "rooms", "units"
  add_foreign_key "service_charges", "accounts"
  add_foreign_key "service_charges", "leases"
  add_foreign_key "service_charges", "units"
  add_foreign_key "sessions", "users"
  add_foreign_key "units", "accounts"
  add_foreign_key "units", "properties"
end
