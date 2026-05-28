class CreateRooms < ActiveRecord::Migration[8.1]
  def change
    create_table :rooms do |t|
      t.references :account, null: false, foreign_key: true
      t.references :unit, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :room_type, null: false, default: 7
      t.text :notes

      t.timestamps
    end

    add_index :rooms, [ :unit_id, :name ]
  end
end
