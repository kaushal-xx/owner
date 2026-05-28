class CreateUnits < ActiveRecord::Migration[8.1]
  def change
    create_table :units do |t|
      t.references :account, null: false, foreign_key: true
      t.references :property, null: false, foreign_key: true
      t.string :name, null: false
      t.string :floor
      t.integer :bedrooms
      t.integer :bathrooms
      t.decimal :area_sq_ft, precision: 12, scale: 2
      t.decimal :rent_amount, precision: 12, scale: 2
      t.integer :status, null: false, default: 0
      t.text :notes

      t.timestamps
    end

    add_index :units, [ :account_id, :status ]
    add_index :units, [ :property_id, :name ]
  end
end
