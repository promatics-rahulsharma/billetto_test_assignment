module Voting
    class EventUpvoted < Fact
    # class EventUpvoted <  RailsEventStore::Event
      SCHEMA = {
        event_id: String,
        user_id: String,
        at: Integer,
      }.freeze
  
      def stream_names
        ["Event$#{data.fetch(:event_id)}", "Voting"]
      end
    end
end