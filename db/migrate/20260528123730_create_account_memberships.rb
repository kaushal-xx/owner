class CreateAccountMemberships < ActiveRecord::Migration[8.1]
  def change
    create_table :account_memberships do |t|
      t.references :account, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :role, null: false, default: 0

      t.timestamps
    end

    add_index :account_memberships, [ :account_id, :user_id ], unique: true
  end
end
