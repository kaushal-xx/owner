class CreateRenters < ActiveRecord::Migration[8.1]
  def change
    create_table :renters do |t|
      t.references :account, null: false, foreign_key: true
      t.string :full_name, null: false
      t.string :phone
      t.string :email
      t.string :emergency_contact_name
      t.string :emergency_contact_phone
      t.integer :status, null: false, default: 0
      t.text :notes

      t.timestamps
    end

    add_index :renters, [ :account_id, :full_name ]
    add_index :renters, [ :account_id, :phone ]
  end
end
