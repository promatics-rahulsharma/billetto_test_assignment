require "rails_helper"

RSpec.describe "VotesController", type: :request do
  describe "POST /api/events/:id/upvote" do
    it "rejects unauthenticated users" do
      post "/api/events/123/upvote"
      expect(response).to have_http_status(:unauthorized).or have_http_status(:forbidden)
    end
  end

  describe "POST /api/events/:id/downvote" do
    it "rejects unauthenticated users" do
      post "/api/events/123/downvote"
      expect(response).to have_http_status(:unauthorized).or have_http_status(:forbidden)
    end
  end
end
