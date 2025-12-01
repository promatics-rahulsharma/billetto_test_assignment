# module Voting
#   def self.subscriptions
#     [
#       ReadModels::Voting::UpdateVotesCount.subscriptions
#     ].reduce(&:merge)
#   end
# end

module Voting
  module Subscriptions
    def self.subscriptions
      [
        ::ReadModels::Voting::UpdateVotesCount.subscripetions
      ].reduce(&:merge)
    end
  end
end

