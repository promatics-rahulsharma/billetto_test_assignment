module Voting
    class EventDownvoted < Fact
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
  