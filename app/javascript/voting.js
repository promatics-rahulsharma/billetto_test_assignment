document.addEventListener("click", async (e) => {
    if (!e.target.classList.contains("vote-btn")) return;
  
    console.log("Voting JS loaded");

    const card = e.target.closest(".event-card");
    const eventId = card.dataset.eventId;
    const isUpvote = e.target.classList.contains("upvote");
  
    // optimistic update
    const likes = card.querySelector(".likes");
    const dislikes = card.querySelector(".dislikes");
  
    if (isUpvote) {
      likes.textContent = parseInt(likes.textContent) + 1;
    } else {
      dislikes.textContent = parseInt(dislikes.textContent) + 1;
    }
  
    try {
        console.log("start api calling..")
      await fetch(`/api/events/${eventId}/${isUpvote ? "upvote" : "downvote"}`, {
        method: "POST",
        headers: {
          "X-CSRF-Token": document.querySelector("[name=csrf-token]").content
        }
      });
    } catch (err) {
      console.error("Voting failed:", err);
    }
  });
  