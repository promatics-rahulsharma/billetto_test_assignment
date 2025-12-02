require "rails_helper"

RSpec.describe "Voting Feature", type: :system do
  before do
    driven_by(:selenium_chrome_headless)
  end

  it "requires login to vote" do
    BillettoEvent.create!(
      external_id: "123",
      title: "Test Event",
      startdate: Time.now,
      image_link: "https://placehold.co/300x200",
      description: "test"
    )

    EventVotesCount.create!(
      event_id: "123",
      likes: 0,
      dislikes: 0
    )

    visit "/"

    # Debug if needed
    # puts page.html

    find(".upvote", match: :first).click

    expect(page).to have_content("Login").or have_content("Sign")
  end
end
