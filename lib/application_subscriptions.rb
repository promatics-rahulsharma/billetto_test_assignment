# class ApplicationSubscriptions
#     def self.build(event_store)
#       new(event_store).handlers
#     end
  
#     def initialize(event_store)
#       @event_store = event_store
#     end

#     def register!
#       all_subscriptions.each do |event_type, handler|
#         event_store.subscribe(handler, to: event_type)
#       end
#     end
  
#     private

#     attr_reader :event_store
  
#     def all_subscriptions
#       top_level_subscriptions
#         .merge(Voting.subscriptions)
#     end
  
  
#     # def handlers
#     #   top_level_subscriptions
#     #     .merge(Voting.subscriptions)
#     # end
  
#     # private
  
#     # attr_reader :event_store
  
#     def top_level_subscriptions
#       { }
#     end
#   end

class ApplicationSubscriptions
  def self.build(event_store)
    new(event_store).register!
  end

  def initialize(event_store)
    @event_store = event_store
  end

  def register!
    all_subscriptions.each do |event_type, handler|
      event_store.subscribe(handler, to: [event_type])
    end
  end

  private

  attr_reader :event_store

  def all_subscriptions
    top_level_subscriptions
      .merge(Voting.subscriptions)
  end

  def top_level_subscriptions
    {}
  end
end

  