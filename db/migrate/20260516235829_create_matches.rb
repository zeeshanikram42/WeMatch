class CreateMatches < ActiveRecord::Migration[8.1]
  def change
    create_table :matches do |t|
      t.references :match_cycle, null: false, foreign_key: true
      t.references :group, null: false, foreign_key: true
      t.integer :member_one_id
      t.integer :member_two_id
      t.integer :matched_topic_id
      t.string :matched_time_window

      t.timestamps
    end
  end
end
