# Developer Guide

This document describes the architectural decisions, domain structure, and internal implementation details of the Billetto Rails Test application.  
It is written to help future developers understand why certain choices were made and how different parts of the system work together.

---

## 1. Technology Choices

### PostgreSQL
PostgreSQL is used as the primary database because:

- It aligns very well with Rails conventions  
- It supports **JSONB**, which allows semi-structured data storage for event payloads  
- It handles higher concurrency compared to SQLite or MySQL  
- Strong indexing support and good performance for read/write heavy workloads  
- Native support for transactions and row-level locking, helpful for event-driven logic  

---

## 2. Architecture & Code Structure

The project follows a **Domain-Driven Design (DDD)** style structure under the `app/domain` folder.  
Each domain is isolated and contains its own logic, events, and services.

Domains implemented:

### 1. **Imports Domain**
Handles ingestion of public events from Billetto's API.

Responsibilities:
- Fetch events from the Billetto API
- Normalize and transform external data
- Persist events into local PostgreSQL
- Trigger domain events related to import

### 2. **Voting Domain**
Handles all upvote / downvote operations on events.

Responsibilities:
- Receive and validate vote actions
- Publish domain events using **Rails Event Store**
- Maintain write models and read models

---

## 3. Voting Domain Details

The voting system is fully event-driven.

### Published Events
- `Voting::EventUpvoted`
- `Voting::EventDownvoted`

These events are published through **Rails Event Store**, which ensures:
- Perfect audit history  
- Traceability  
- Event replay capability  
- Loose coupling between write logic and read logic  

### Tables Used

#### 1. `user_event_votes`
Stores **every user's individual vote**.  
This table ensures:

- A user can only vote once per event  
- We can check when they change from upvote → downvote or vice versa  
- Prevents double voting  
- Provides full audit trail of who voted what

#### 2. `event_votes_counters`
This is a **read model** optimized for fast display.  

Stores:
- Total upvotes per event  
- Total downvotes per event  

Why a read model?
- Counting votes from the event store or user_event_votes table on every request is expensive  
- Read model gives instant lookup  
- Keeps the UI responsive even with large datasets

### How the Workflow Looks

1. User clicks Upvote/Downvote  
2. Clerk authentication ensures the user is logged in  
3. Voting::Service Publishes an event  
4. Event handler updates:
   - `user_event_votes`
   - `event_votes_counters`

---

## 4. Authentication (Clerk.com)

Clerk is used for login and session handling.

- Clerk handles frontend authentication
- Server verifies session tokens
- Only authenticated users can vote

---

## 5. Importing Billetto Events

The application includes a Rake task:

```
rails billetto:import
```

This task:
- Fetches all public events from Billetto
- Parses and validates the data
- Stores the events into PostgreSQL
- Prepares them for UI rendering and voting

---

## 6. Why Rails Event Store?

Rails Event Store is used because:

- Provides full event history  
- Makes the system future-proof for analytics  
- Simplifies read model creation  
- Allows easy debugging of voting issues  
- Plays nicely with DDD architecture  

The voting feature is designed to be replayable and inspectable.

---

## 7. Key Notes for Developers

- **PostgreSQL JSONB** is used heavily for imported event payloads.
- **DDD structure** keeps business logic isolated inside domains.
- **Import domain** handles all Billetto ingestion logic.
- **Voting domain** is fully event-driven using Rails Event Store.
- Use `user_event_votes` to check if a user already voted on an event.
- Use `event_votes_counters` to quickly display total vote counts.
- Authentication uses Clerk; UI state requires refresh after login.
- Code is prepared for extension (comments, new vote types, analytics, etc).

---


## 8. Future Improvements (Optional)

- Add caching for event listings
- Add administrative Route to import or sync the events
-

## Scaling High-Concurrency Voting
The current voting system uses PostgreSQL row-level locking to ensure data accuracy and prevent race conditions. This approach is reliable for normal traffic and can handle thousands of concurrent votes safely.

For higher concurrency (e.g., very large traffic spikes or hundreds of thousands of votes), the system can be extended using a batching model similar to platforms like Facebook and Instagram. Instead of writing every vote directly to the database, votes are first stored in an in-memory cache such as Redis, and then aggregated and written to PostgreSQL in batches by background workers (e.g., Sidekiq). This significantly reduces database load and allows the application to scale to millions of votes with high performance and accuracy.


---

## End of Developer Guide

