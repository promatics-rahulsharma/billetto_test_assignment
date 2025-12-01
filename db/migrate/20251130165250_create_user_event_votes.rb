class CreateUserEventVotes < ActiveRecord::Migration[7.0]
  def change
    create_table :user_event_votes do |t|
      t.string :event_id, null: false
      t.string :user_id, null: false
      t.integer :vote, null: false # 1 or -1
      t.timestamps
    end

    add_index :user_event_votes, [:event_id, :user_id], unique: true
    add_index :user_event_votes, :user_id
  end
end
