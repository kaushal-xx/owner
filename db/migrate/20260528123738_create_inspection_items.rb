class CreateInspectionItems < ActiveRecord::Migration[8.1]
  def change
    create_table :inspection_items do |t|
      t.references :account, null: false, foreign_key: true
      t.references :inspection_report, null: false, foreign_key: true
      t.references :inventory_item, null: true, foreign_key: true
      t.string :name, null: false
      t.integer :quantity, null: false, default: 1
      t.integer :condition, null: false, default: 1
      t.text :notes
      t.integer :renter_response, null: false, default: 0
      t.text :renter_notes

      t.timestamps
    end

    add_index :inspection_items, [ :account_id, :renter_response ]
  end
end
