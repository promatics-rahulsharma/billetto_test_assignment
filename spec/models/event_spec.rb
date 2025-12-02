require "rails_helper"

RSpec.describe BillettoEvent, type: :model do
  it "is valid with required attributes" do
    event = BillettoEvent.new(
      external_id: "123",
      title: "Sample Event",
      startdate: Time.now
    )
    expect(event).to be_valid
  end

  it "is invalid without a title" do
    event = BillettoEvent.new(title: nil)
    expect(event).not_to be_valid
  end

  it "is invalid without a startdate" do
    event = BillettoEvent.new(startdate: nil)
    expect(event).not_to be_valid
  end

  it "is invalid without external_id" do
    event = BillettoEvent.new(external_id: nil)
    expect(event).not_to be_valid
  end
end
