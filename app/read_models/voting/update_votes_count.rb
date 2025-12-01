# module ReadModels
#   module Voting
#     class UpdateVotesCount
#       # include Handler.async(queue: "voting")
#       include ::Handler.async(queue: "voting")


#       subscribes_to ::Voting::EventUpvoted
#       subscribes_to ::Voting::EventDownvoted

#       class Count < ApplicationRecord
#         self.table_name = "event_votes_counts"
#       end

#       def call(fact)
#         data = fact.data
#         event_id = data[:event_id]
#         user_id  = data[:user_id]

#         ApplicationRecord.transaction do
#           record = Count.lock.find_or_initialize_by(event_id: event_id)
#           record.likes     ||= 0
#           record.dislikes  ||= 0

#           case fact
#           when ::Voting::EventUpvoted
#             handle_upvote(record, event_id, user_id)
#           when ::Voting::EventDownvoted
#             handle_downvote(record, event_id, user_id)
#           end

#           record.save!
#         end
#       end

#       private

#       def handle_upvote(record, event_id, user_id)
#         prev = UserVote.find_by(event_id: event_id, user_id: user_id)

#         if prev.nil?
#           record.likes += 1
#         elsif prev.vote == -1
#           record.dislikes -= 1
#           record.likes += 1
#         else
#           return
#         end

#         UserVote.upsert(
#           {
#             event_id: event_id, user_id: user_id, vote: 1,
#             updated_at: Time.current, created_at: Time.current
#           },
#           unique_by: [:event_id, :user_id]
#         )
#       end

#       def handle_downvote(record, event_id, user_id)
#         prev = UserVote.find_by(event_id: event_id, user_id: user_id)

#         if prev.nil?
#           record.dislikes += 1
#         elsif prev.vote == 1
#           record.likes -= 1
#           record.dislikes += 1
#         else
#           return
#         end

#         UserVote.upsert(
#           {
#             event_id: event_id, user_id: user_id, vote: -1,
#             updated_at: Time.current, created_at: Time.current
#           },
#           unique_by: [:event_id, :user_id]
#         )
#       end

#       def UserVote
#         ::UserEventVote
#       end
#     end
#   end
# # end

# module ReadModels
#   module Voting
#     class UpdateVotesCount
#       class << self

#         # MUST match the event class EXACTLY
#         def subscriptions
#           {
#             "Voting::EventUpvoted" => method(:call)
#           }
#         end

#         def call(event)
#           puts "------ EVENT RECEIVED ------"
#           puts "Class: #{event.class}"
#           puts "Data:  #{event.data}"
#           puts "-----------------------------"
#         end
#       end
#     end
#   end
# end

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
          puts "evet call.."
          data = event.data
          event_id = data.fetch(:event_id)
          user_id  = data.fetch(:user_id)

          ApplicationRecord.transaction do
            record = Count.lock.find_or_initialize_by(event_id: event_id)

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

        # Counter table
        class Count < ApplicationRecord
          self.table_name = "event_votes_counts"
        end

        # Determines the vote history table
        def UserVote
          ::UserEventVote
        end

        def handle_upvote(record, event_id, user_id)
          prev = UserVote.find_by(event_id: event_id, user_id: user_id)

          if prev.nil?
            record.likes += 1
          elsif prev.vote == -1
            record.dislikes -= 1
            record.likes += 1
          else
            return
          end

          UserVote.upsert(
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
          prev = UserVote.find_by(event_id: event_id, user_id: user_id)

          if prev.nil?
            record.dislikes += 1
          elsif prev.vote == 1
            record.likes -= 1
            record.dislikes += 1
          else
            return
          end

          UserVote.upsert(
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

