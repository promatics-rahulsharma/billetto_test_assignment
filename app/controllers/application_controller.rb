class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  include Clerk::Authenticatable
  helper_method :current_clerk_user, :clerk_user_signed_in?

  private

  def current_clerk_user
    clerk.user
  end

  def clerk_user_signed_in?
    current_clerk_user.present?
  end

  def require_clerk_authentication!
    unless clerk.user
      render json: { error: "You must be logged in" }, status: :unauthorized
    end
  end
end