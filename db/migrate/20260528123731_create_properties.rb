class CreateProperties < ActiveRecord::Migration[8.1]
  def change
    create_table :properties do |t|
      t.references :account, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :property_type, null: false, default: 0
      t.string :address_line1
      t.string :address_line2
      t.string :city
      t.string :state
      t.string :postal_code
      t.string :country
      t.text :notes

      t.timestamps
    end

    add_index :properties, [ :account_id, :name ]
  end
end
