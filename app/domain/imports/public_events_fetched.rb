module Imports
  class PublicEventsFetched < Fact
    SCHEMA = {
      fetched_at: Time,
      count: Integer,
      next_url: String
    }.freeze

    def stream_names
      ["Imports$Fetch"]
    end
   end
end
