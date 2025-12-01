class CreateBillettoEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :billetto_events do |t|
      t.string :external_id, null: false           # Billetto event id
      t.string :title, null: false
      t.text :description
      t.string :url
      t.string :image_link
      t.datetime :startdate
      t.datetime :enddate
      t.boolean :availability
      t.jsonb :raw_payload, default: {}, null: false
      t.timestamps
    end

    add_index :billetto_events, :external_id, unique: true
    add_index :billetto_events, :startdate
    add_index :billetto_events, :title
  end
end
