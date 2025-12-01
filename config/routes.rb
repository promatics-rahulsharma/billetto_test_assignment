Rails.application.routes.draw do
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Home routes
  root "events#index"
  # get "/protected", to: "home#protected"

  # Event browsing
  resources :events, only: [:index, :show]

  namespace :api do
    resources :events, only: [] do
      member do
        post :upvote, to: "votes#upvote"
        post :downvote, to: "votes#downvote"
      end
    end
  end
end
