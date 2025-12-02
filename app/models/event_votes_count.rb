class EventVotesCount < ApplicationRecord
    self.table_name = "event_votes_counts"
  
    belongs_to :event,
               class_name: "BillettoEvent",
               foreign_key: :event_id,
               primary_key: :external_id,
               optional: true
  end
  