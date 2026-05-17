class CreateTopics < ActiveRecord::Migration[8.1]
  def change
    create_table :topics do |t|
      t.string :name
      t.boolean :active

      t.timestamps
    end
  end
end
