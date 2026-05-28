class CreateServiceCharges < ActiveRecord::Migration[8.1]
  def change
    create_table :service_charges do |t|
      t.references :account, null: false, foreign_key: true
      t.references :lease, null: true, foreign_key: true
      t.references :unit, null: true, foreign_key: true
      t.string :name, null: false
      t.text :description
      t.integer :charge_type, null: false, default: 3
      t.decimal :amount, precision: 12, scale: 2, null: false
      t.date :starts_on
      t.date :ends_on
      t.boolean :active, null: false, default: true

      t.timestamps
    end

    add_index :service_charges, [ :account_id, :active ]
    add_index :service_charges, [ :lease_id, :charge_type ]
  end
end
