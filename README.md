Billetto Rails Application

This is a Rails 8 application that imports events from the Billetto public API and provides basic features like upvoting and downvoting on events.

Requirements

Ruby 3.2.x

Rails 8.x

PostgreSQL

Setup

Install gems:

bundle install


Set up the database:

rails db:create
rails db:migrate


Start the server:

bin/rails server


The application will run at:

http://localhost:3000

Import Events from Billetto

To fetch and store events from Billetto:

rails billetto:import


This will pull events from the Billetto public API and store them locally.

Project Structure (Relevant Parts)
app/
 ├── domain/
 │    └── voting/
 │         ├── event_upvoted.rb
 │         ├── event_downvoted.rb
 │         └── service.rb
 │
 ├── integrations/
 │    └── billetto/
 │         ├── adapter.rb
 │         └── errors.rb
 │
 ├── controllers/
 │    └── api/
 │         └── votes_controller.rb

Voting System Overview

The voting feature uses domain events.

Events

Voting::EventUpvoted

Voting::EventDownvoted

Service

Voting::Service handles upvote and downvote actions.

Import Task

The Billetto import task loads event data into the system and may trigger domain events during processing.

Running in Development

Start Rails:

bin/rails server

Notes

Domain logic is stored under app/domain.

The import event can be run any time to refresh event data.

Voting logic is handled through the domain service and events.# billetto_test_assignment
