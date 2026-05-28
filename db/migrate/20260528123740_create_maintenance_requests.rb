class CreateMaintenanceRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :maintenance_requests do |t|
      t.references :account, null: false, foreign_key: true
      t.references :unit, null: false, foreign_key: true
      t.references :lease, null: true, foreign_key: true
      t.references :renter, null: true, foreign_key: true
      t.string :title, null: false
      t.text :description, null: false
      t.integer :category, null: false, default: 6
      t.integer :priority, null: false, default: 1
      t.integer :status, null: false, default: 0
      t.boolean :chargeable, null: false, default: false
      t.decimal :estimated_amount, precision: 12, scale: 2
      t.decimal :final_amount, precision: 12, scale: 2
      t.datetime :resolved_at
      t.text :owner_notes

      t.timestamps
    end

    add_index :maintenance_requests, [ :account_id, :status ]
    add_index :maintenance_requests, [ :unit_id, :status ]
  end
end
