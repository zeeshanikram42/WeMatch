class ChangeAvailabilityWindowToDatetimeRange < ActiveRecord::Migration[8.1]
  def change
    # 1. Remove the old string column
    remove_column :availability_submissions, :availability_window, :string

    # 2. Add the new datetime columns
    add_column :availability_submissions, :available_from, :datetime, null: false
    add_column :availability_submissions, :available_until, :datetime, null: false
  end
end