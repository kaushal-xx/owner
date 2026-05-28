class CreateLeases < ActiveRecord::Migration[8.1]
  def change
    create_table :leases do |t|
      t.references :account, null: false, foreign_key: true
      t.references :unit, null: false, foreign_key: true
      t.references :renter, null: false, foreign_key: true
      t.date :start_date, null: false
      t.date :end_date
      t.decimal :rent_amount, precision: 12, scale: 2, null: false
      t.decimal :deposit_amount, precision: 12, scale: 2
      t.integer :billing_cycle, null: false, default: 0
      t.integer :status, null: false, default: 0
      t.text :terms

      t.timestamps
    end

    add_index :leases, [ :account_id, :status ]
    add_index :leases, [ :unit_id, :status ]
    add_index :leases, [ :renter_id, :status ]
  end
end
