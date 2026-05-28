class CreateInvoiceItems < ActiveRecord::Migration[8.1]
  def change
    create_table :invoice_items do |t|
      t.references :account, null: false, foreign_key: true
      t.references :invoice, null: false, foreign_key: true
      t.string :description, null: false
      t.decimal :quantity, precision: 10, scale: 2, null: false, default: 1
      t.decimal :amount, precision: 12, scale: 2, null: false
      t.string :source_type
      t.bigint :source_id

      t.timestamps
    end

    add_index :invoice_items, [ :source_type, :source_id ]
  end
end
