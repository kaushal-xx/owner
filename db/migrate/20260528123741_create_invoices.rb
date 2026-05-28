class CreateInvoices < ActiveRecord::Migration[8.1]
  def change
    create_table :invoices do |t|
      t.references :account, null: false, foreign_key: true
      t.references :lease, null: false, foreign_key: true
      t.references :renter, null: false, foreign_key: true
      t.string :number, null: false
      t.date :due_date, null: false
      t.date :period_start
      t.date :period_end
      t.integer :status, null: false, default: 0
      t.decimal :subtotal, precision: 12, scale: 2, null: false, default: 0
      t.decimal :total, precision: 12, scale: 2, null: false, default: 0

      t.timestamps
    end

    add_index :invoices, [ :account_id, :number ], unique: true
    add_index :invoices, [ :account_id, :status ]
    add_index :invoices, [ :renter_id, :due_date ]
  end
end
