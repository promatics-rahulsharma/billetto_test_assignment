require "rails_helper"

RSpec.describe "Voting Events" do
  let(:event_store) { Rails.configuration.event_store }

  it "creates an EventUpvoted in the event store" do
    expect {
      event_store.publish(
        Voting::EventUpvoted.new(
          data: { event_id: "event_1", user_id: "user_123" }
        )
      )
    }.to change { event_store.read.count }.by(1)
  end

  it "creates an EventDownvoted in the event store" do
    expect {
      event_store.publish(
        Voting::EventDownvoted.new(
          data: { event_id: "event_1", user_id: "user_123" }
        )
      )
    }.to change { event_store.read.count }.by(1)
  end
end
