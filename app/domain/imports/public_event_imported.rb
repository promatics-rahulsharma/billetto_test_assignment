module Imports
  class PublicEventImported < Fact
    SCHEMA = {
      external_id: String,
      title: String,
      startdate: Time
    }.freeze

    def stream_names
      ["Imports$Event$#{data.fetch(:external_id)}"]
    end
  end
end
