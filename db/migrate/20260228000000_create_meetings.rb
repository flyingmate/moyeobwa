class CreateMeetings < ActiveRecord::Migration[8.0]
  def change
    create_table :meetings do |t|
      t.string :title, null: false
      t.text :description
      t.string :location
      t.datetime :starts_at
      t.integer :max_participants

      t.timestamps
    end
  end
end
