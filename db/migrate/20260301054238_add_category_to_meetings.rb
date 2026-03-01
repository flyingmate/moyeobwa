class AddCategoryToMeetings < ActiveRecord::Migration[8.1]
  def change
    add_reference :meetings, :category, foreign_key: true
  end
end
