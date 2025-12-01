class HomeController < ApplicationController
    before_action :require_clerk_authentication!, only: :protected


    def index
      @user = current_clerk_user
    end
  
      def protected
    render json: { message: "You are logged in as #{current_clerk_user.id}" }
   end
  end
  