def vote_state
    count = EventVotesCount.find_by(event_id: params[:id])
    user_vote = UserEventVote.find_by(event_id: params[:id], user_id: current_user_id)
    render json: { likes: count&.likes.to_i, dislikes: count&.dislikes.to_i, user_vote: user_vote&.vote }
  end
  