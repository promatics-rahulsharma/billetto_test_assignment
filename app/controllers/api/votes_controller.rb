module Api
    class VotesController < ApiController
      before_action :require_clerk_authentication! 
  
      def upvote
        Rails.configuration.command_bus.call(Voting::UpvoteEvent.new(event_id: params[:id].to_s, user_id: current_clerk_user.id))
        head :accepted
      end
  
      def downvote
        Rails.configuration.command_bus.call(Voting::DownvoteEvent.new(event_id: params[:id].to_s, user_id: current_clerk_user.id))
        head :accepted
      end
  
      private
  
      # def current_user_id
      #   clerk.user.id 
      # end
    end
  end
  