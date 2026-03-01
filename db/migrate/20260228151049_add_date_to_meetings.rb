class AddDateToMeetings < ActiveRecord::Migration[8.1]
  def change
    add_column :meetings, :date, :date
  end
end
