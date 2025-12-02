module ReadModels
  module Voting
    class UpdateVotesCount
      
      class << self
        # Register all events here
        def subscriptions
          {
            "Voting::EventUpvoted"   => method(:call),
            "Voting::EventDownvoted" => method(:call)
          }
        end

        def call(event)
          puts "====== EVENT RECEIVED ======"
          puts "Class: #{event.class}"
          puts "Full event object: #{event.inspect}"
          puts "Raw data: #{event.data.inspect}"
          puts "============================"
          data = event.data
          event_id = data.fetch(:event_id)
          user_id  = data.fetch(:user_id)

          ApplicationRecord.transaction do
            record = EventVotesCount.lock.find_or_initialize_by(event_id: event_id)

            record.likes    ||= 0
            record.dislikes ||= 0

            case event
            when ::Voting::EventUpvoted
              handle_upvote(record, event_id, user_id)
            when ::Voting::EventDownvoted
              handle_downvote(record, event_id, user_id)
            end

            record.save!
          end
        end

        private

        # # Counter table
        # class Count < ApplicationRecord
        #   self.table_name = "event_votes_counts"
        # end

        # Determines the vote history table
        def user_vote_model
          ::UserEventVote
        end

        def handle_upvote(record, event_id, user_id)
          prev = user_vote_model.find_by(event_id: event_id, user_id: user_id)

          if prev.nil?
            record.likes += 1
          elsif prev.vote == -1
            record.dislikes -= 1
            record.likes += 1
          else
            return
          end

          user_vote_model.upsert(
            {
              event_id: event_id,
              user_id: user_id,
              vote: 1,
              updated_at: Time.current,
              created_at: Time.current
            },
            unique_by: [:event_id, :user_id]
          )
        end

        def handle_downvote(record, event_id, user_id)
          prev = user_vote_model.find_by(event_id: event_id, user_id: user_id)

          if prev.nil?
            record.dislikes += 1
          elsif prev.vote == 1
            record.likes -= 1
            record.dislikes += 1
          else
            return
          end

          user_vote_model.upsert(
            {
              event_id: event_id,
              user_id: user_id,
              vote: -1,
              updated_at: Time.current,
              created_at: Time.current
            },
            unique_by: [:event_id, :user_id]
          )
        end
      end
    end
  end
end



