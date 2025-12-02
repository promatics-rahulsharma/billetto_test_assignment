class BillettoEvent < ApplicationRecord
      has_one :votes_count,
      class_name: "EventVotesCount",
      foreign_key: :event_id,
      primary_key: :external_id
    
    validates :external_id, presence: true, uniqueness: true
    validates :title, presence: true
  
    # helper accessors for common fields
    def user_vote(user_id)
      UserEventVote.find_by(event_id: external_id, user_id: user_id)&.vote
    end
    
  end
  