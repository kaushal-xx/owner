class CreateInventoryItems < ActiveRecord::Migration[8.1]
  def change
    create_table :inventory_items do |t|
      t.references :account, null: false, foreign_key: true
      t.references :unit, null: false, foreign_key: true
      t.references :room, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :category, null: false, default: 6
      t.integer :quantity, null: false, default: 1
      t.integer :condition, null: false, default: 1
      t.text :notes
      t.boolean :owner_responsibility, null: false, default: true

      t.timestamps
    end

    add_index :inventory_items, [ :account_id, :name ]
    add_index :inventory_items, [ :room_id, :category ]
  end
end
