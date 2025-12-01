module Voting
  class Service
    include Command::Handler  

    def initialize(event_store: Rails.configuration.event_store)
      @event_store = event_store
    end

    def upvote(cmd)
      fact = Voting::EventUpvoted.strict(
        data: {
          event_id: cmd.event_id,
          user_id: cmd.user_id,
          at: (Time.now.to_f * 1000).to_i
        }
      )
      event_store.publish(fact)
    end

    def downvote(cmd)
      fact = Voting::EventDownvoted.strict(
        data: {
          event_id: cmd.event_id,
          user_id: cmd.user_id,
          at: (Time.now.to_f * 1000).to_i
        }
      )
      event_store.publish(fact)
    end

    private

    attr_reader :event_store
  end
end
