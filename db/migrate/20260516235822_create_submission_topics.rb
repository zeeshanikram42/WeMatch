class CreateSubmissionTopics < ActiveRecord::Migration[8.1]
  def change
    create_table :submission_topics do |t|
      t.references :availability_submission, null: false, foreign_key: true
      t.references :topic, null: false, foreign_key: true

      t.timestamps
    end
  end
end
