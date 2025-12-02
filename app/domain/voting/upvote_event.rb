module Voting
    class UpvoteEvent
      include Command::Executable
      
      attr_accessor :event_id, :user_id

      def initialize(user_id:, event_id:)
        @event_id = event_id
        @user_id = user_id
      end

      
  
      def call
        Voting::Service.new.upvote(self)
      end
  
    end
  end
  