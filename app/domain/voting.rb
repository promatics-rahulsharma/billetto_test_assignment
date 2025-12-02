require_dependency '../read_models/voting/update_votes_count'


module Voting
    def self.subscriptions
      [
        ::ReadModels::Voting::UpdateVotesCount.subscriptions

      ].reduce(&:merge)
    end
  end
  


