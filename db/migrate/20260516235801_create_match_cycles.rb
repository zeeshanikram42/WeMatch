class CreateMatchCycles < ActiveRecord::Migration[8.1]
  def change
    create_table :match_cycles do |t|
      t.datetime :starts_at
      t.datetime :ends_at
      t.string :status

      t.timestamps
    end
  end
end
