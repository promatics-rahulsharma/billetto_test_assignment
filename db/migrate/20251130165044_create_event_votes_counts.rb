class CreateEventVotesCounts < ActiveRecord::Migration[8.1]
  def change
    create_table :event_votes_counts do |t|
      t.string :event_id
      t.integer :likes
      t.integer :dislikes

      t.timestamps
    end
    add_index :event_votes_counts, :event_id, unique: true
  end
end
