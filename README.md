# Billetto Rails Application

This is a Rails 8 application that imports events from the Billetto Public API and provides an upvote/downvote system using a domain-driven design (DDD) structure.

## 🚀 Features

- Import events from the Billetto Public API  
- Upvote & downvote events  
- Domain-driven design for voting logic  
- Rails Event Store for publishing domain events  
- Postgres database using JSONB  
- Authentication using Clerk.dev  
- Secure credentials with Rails Credentials + `.env` fallback  

## 📦 Requirements

- Ruby 3.2.x  
- Rails 8.x  
- PostgreSQL  
- Bundler  
- Clerk.dev keys (publishable + secret key)  
- Billetto API Keypair  

## 🛠️ Setup Instructions

### Clone the Repository
```bash
git clone <repo-url>
cd billetto_app

### 1. Install dependencies
```bash
bundle install
```

### 2. Configure the database
```bash
rails db:create
rails db:migrate
```

## 🔑 Credentials Setup (Clerk + Billetto API Keys)

The application reads sensitive credentials from **Rails Credentials** with fallback support for `.env` variables.

### Add credentials via Rails:
```bash
EDITOR="nano" bin/rails credentials:edit
```

Insert:
```yaml
clerk:
  publishable_key: your_clerk_publishable_key
  secret_key: your_clerk_secret_key

billetto:
  api_keypair: your_billetto_api_keypair
```

### .env` setup  
Create `.env` file:

# Required
BILLETTO_BASE_URL=https://billetto.dk/api/v3/public

# Optional — used only if Rails credentials do not exist
CLERK_PUBLISHABLE_KEY=xxx
CLERK_SECRET_KEY=yyy
BILLETTO_API_KEYPAIR=zzz
```

### How credentials are loaded in the app:
```rb
Clerk.configure do |config|
  config.publishable_key = Rails.application.credentials.dig(:clerk, :publishable_key) || ENV["CLERK_PUBLISHABLE_KEY"]
  config.secret_key      = Rails.application.credentials.dig(:clerk, :secret_key)      || ENV["CLERK_SECRET_KEY"]
end

Rails.configuration.to_prepare do
  Rails.configuration.billetto = Billetto::Adapter.new(
    Rails.application.credentials.dig(:billetto, :api_keypair) ||
    ENV["BILLETTO_API_KEYPAIR"]
  )
end
```

## ▶️ Start the Application

```bash
rails s
```

Visit: http://localhost:3000

## 📥 Import Events from Billetto

```bash
rails billetto:import
```

## 🗳️ Voting System Overview

- `Voting::EventUpvoted`
- `Voting::EventDownvoted`
- `Voting::Service` handles vote logic + publishes domain events

## 🗂️ Project Structure

```
app/
 ├── domain/
 │    └── voting/
 │         ├── event_upvoted.rb
 │         ├── event_downvoted.rb
 │         ├── service.rb
 │         ├── upvote_event.rb
 │         └── downvote_event.rb
 │
 ├── integrations/
 │    └── billetto/
 │         ├── adapter.rb
 │         └── errors.rb
 │
 ├── controllers/
 │    └── api/
 │         └── votes_controller.rb
```

## 🧠 Domain Logic Notes

- Core logic stored in `app/domain/`
- Event-driven architecture
- Thin controllers, rich services

```

