document.addEventListener("click", async (e) => {
  if (!e.target.classList.contains("vote-btn")) return;

  if (!Clerk.user) {
    Clerk.openSignIn({
      afterSignInUrl: window.location.href
    });
    return; // stop here (do NOT call vote API)
  }
  
  const card = e.target.closest(".event-card");
  const eventId = card.dataset.eventId;
  const isUpvote = e.target.classList.contains("upvote");

  const likes = card.querySelector(".likes");
  const dislikes = card.querySelector(".dislikes");

  const upBtn = card.querySelector(".upvote");
  const downBtn = card.querySelector(".downvote");

  try {
    const response = await fetch(`/api/events/${eventId}/${isUpvote ? "upvote" : "downvote"}`, {
      method: "POST",
      headers: {
        "X-CSRF-Token": document.querySelector("[name=csrf-token]").content
      }
    });

    if (response.ok) {
      const data = await response.json();
      likes.textContent = data.likes;
      dislikes.textContent = data.dislikes;

      upBtn.classList.remove("active");
      downBtn.classList.remove("active");

      if (isUpvote) {
        upBtn.classList.add("active");
      } else {
        downBtn.classList.add("active");
      }
    }


  } catch (err) {
    console.error("Voting failed:", err);
  }
});

  