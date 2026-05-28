class CreateInspectionReports < ActiveRecord::Migration[8.1]
  def change
    create_table :inspection_reports do |t|
      t.references :account, null: false, foreign_key: true
      t.references :lease, null: false, foreign_key: true
      t.references :unit, null: false, foreign_key: true
      t.references :renter, null: false, foreign_key: true
      t.integer :report_type, null: false, default: 0
      t.integer :status, null: false, default: 0
      t.text :owner_notes
      t.text :renter_notes
      t.datetime :approved_at
      t.string :approved_by_name
      t.string :approval_ip
      t.text :signature

      t.timestamps
    end

    add_index :inspection_reports, [ :account_id, :status ]
    add_index :inspection_reports, [ :lease_id, :report_type ]
  end
end
