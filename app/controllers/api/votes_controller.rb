module Api
    class VotesController < ApiController
      before_action :require_clerk_authentication! 
  
      def upvote
        puts "PARAMS: #{params.inspect}"

        # Rails.configuration.command_bus.call(Voting::UpvoteEvent.new(event_id: params[:id].to_s, user_id: current_clerk_user.id))
        Rails.configuration.command_bus.call(Voting::UpvoteEvent.new(event_id: params[:id].to_s, user_id: current_clerk_user.id))
        # head :accepted
        render_updated_counts
      end
  
      def downvote
        Rails.configuration.command_bus.call(Voting::DownvoteEvent.new(event_id: params[:id].to_s, user_id: current_clerk_user.id))
        # head :accepted
        render_updated_counts
      end
  
      private
  
      # def current_user_id
      #   clerk.user.id 
      # end
      def render_updated_counts
        count = EventVotesCount.find_by(event_id: params[:id].to_s)
  
        render json: {
          likes: count&.likes || 0,
          dislikes: count&.dislikes || 0
        }
      end
    end
  end
  