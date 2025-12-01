class Fact < RubyEventStore::Event
    def self.strict(data:)
      new(data: data)
    end
  
    def stream_names
      ["Events$#{event_type}"]
    end
  end
  