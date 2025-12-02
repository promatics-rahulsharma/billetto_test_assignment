class EventsController < ApplicationController
  include Pagy::Backend 
  
    # def index
    #   @pagy, @events = pagy(BillettoEvent.order(startdate: :asc), items: 20)

    # end

    def index
      events = BillettoEvent
                  .left_joins(:votes_count)
                  .select("billetto_events.*, event_votes_counts.likes AS likes, event_votes_counts.dislikes AS dislikes")
                  .order(startdate: :asc)
    
      @pagy, @events = pagy(events, items: 20)
    
      if clerk_user_signed_in?
        user_votes = UserEventVote
          .where(user_id: current_clerk_user.id, event_id: @events.map(&:external_id))
          .pluck(:event_id, :vote)
          .to_h
    
        @user_votes = user_votes
      else
        @user_votes = {}
      end
    end
  
    def show
      @event = BillettoEvent.find_by!(external_id: params[:id])
    end
  end