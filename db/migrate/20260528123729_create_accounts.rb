class CreateAccounts < ActiveRecord::Migration[8.1]
  def change
    create_table :accounts do |t|
      t.string :name, null: false
      t.string :legal_name
      t.string :contact_email
      t.string :contact_phone
      t.integer :status, null: false, default: 0

      t.timestamps
    end
  end
end
