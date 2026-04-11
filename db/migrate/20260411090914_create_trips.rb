class CreateTrips < ActiveRecord::Migration[8.1]
  def change
    create_table :trips do |t|
      t.references :user, null: false, foreign_key: true
      t.string :start_location
      t.decimal :budget
      t.integer :total_days
      t.text :itinerary

      t.timestamps
    end
  end
end
