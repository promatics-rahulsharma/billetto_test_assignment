module Voting
  class DownvoteEvent
    include Command::Executable
    attribute :event_id, String
    attribute :user_id, String

    validates :event_id, :user_id, presence: true

    def call
      Voting::Service.new.downvote(self)
    end
  end
end
