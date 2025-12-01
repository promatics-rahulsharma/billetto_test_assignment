module Voting
    class UpvoteEvent
      include Command::Executable
      attribute :event_id, String
      attribute :user_id, String
  
      validates :event_id, :user_id, presence: true
  
      def call
        Voting::Service.new.upvote(self)
      end
  
    end
  end
  