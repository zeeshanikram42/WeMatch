class CreateAvailabilitySubmissions < ActiveRecord::Migration[8.1]
  def change
    create_table :availability_submissions do |t|
      t.references :member, null: false, foreign_key: true
      t.references :group, null: false, foreign_key: true
      t.references :match_cycle, null: false, foreign_key: true
      t.string :availability_window
      t.datetime :submitted_at

      t.timestamps
    end
  end
end
