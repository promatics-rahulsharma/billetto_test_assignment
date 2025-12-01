require_dependency '../read_models/voting/update_votes_count'


module Voting
    def self.subscriptions
      [
        # Voting::Subscriptions.subscriptions
        ::ReadModels::Voting::UpdateVotesCount.subscriptions
        # -> { ::ReadModels::Voting::UpdateVotesCount.subscriptions }

      ].reduce(&:merge)
    end
  end
  

# module Voting
#   def self.subscriptions
#     [
#       VoteLogger.subscriptions
#     ].reduce(&:merge)
#   end
# end
