class EventsController < ApplicationController
  include Pagy::Backend 
  
    def index
      @pagy, @events = pagy(BillettoEvent.order(startdate: :asc), items: 20)

    end
  
    def show
      @event = BillettoEvent.find_by!(external_id: params[:id])
    end
  end