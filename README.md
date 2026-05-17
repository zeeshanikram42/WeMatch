
# WE Match

**WE Match** is an internal networking tool that connects members of a community for structured one-on-one conversations based on shared interests and compatible availability. Matches occur within groups every two weeks, and introduction emails are sent automatically.

---

## Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Data Model](#data-model)
- [Matching Logic](#matching-logic)
- [Setup Instructions](#setup-instructions)
- [Running the Application](#running-the-application)
- [Background Jobs](#background-jobs)
- [Testing Emails](#testing-emails)
- [Deployment](#deployment)
- [Future Improvements](#future-improvements)
- [License](#license)

---

## Features

- **Member Management** – Create, edit, and delete members with group assignments.
- **Group Management** – Organise members into groups; matching only happens within the same group.
- **Topic Management** – Admins define active topics; members select multiple topics per submission.
- **Match Cycles** – Biweekly cycles with start/end dates; each cycle can be processed independently.
- **Availability Submissions** – Members submit a time window (start + end) and topic interests for a given cycle.
- **Matching Algorithm** – Pairs members in the same group with overlapping availability and shared topics, avoiding recent matches.
- **Email Notifications** – Introduction emails sent to matched pairs with the suggested overlapping time window.
- **Background Processing** – Matching runs asynchronously with Sidekiq.
- **Admin Dashboard** – Sidekiq web interface for monitoring jobs.

---

## Tech Stack

| Category | Technology |
|----------|------------|
| Backend | Ruby on Rails 8.0+ |
| Database | PostgreSQL |
| Background Jobs | Sidekiq, Redis |
| Frontend | Hotwire (Turbo + Stimulus) |
| Email (Dev) | Letter Opener |
| Email (Prod) | SendGrid / Postmark (configurable) |
| Web Server | Puma |

---

## Data Model

![Entity Relationship Diagram placeholder - describe relationships]

**Core tables:**
- `members` – name, email, admin flag
- `groups` – name, description
- `group_memberships` – joins members and groups (many-to-many)
- `topics` – name, active flag (admin managed)
- `match_cycles` – starts_at, ends_at, status
- `availability_submissions` – member_id, group_id, cycle_id, available_from, available_until, submitted_at
- `submission_topics` – joins submissions and topics
- `matches` – cycle_id, group_id, member_one_id, member_two_id, matched_topic_id, matched_time_window

**Key relationships:**
- Members ↔ Groups : many-to-many via GroupMembership
- Submissions ↔ Topics : many-to-many via SubmissionTopics
- Matches reference two members (member_one, member_two) but no explicit join table

---

## Matching Logic

The algorithm runs per match cycle and follows these rules:

1. **Group‑only** – Members are matched only with others in the same group.
2. **Overlapping availability** – Two time windows must overlap (`a.from < b.until && b.from < a.until`).
3. **Shared topics** – At least one topic in common is required.
4. **Avoid recent matches** – Members who have been matched together in the last 3 months are not paired again.
5. **One match per group per cycle** – A member can be matched **once per group** (allows multiple matches if the member belongs to multiple groups).
6. **Random order** – Submissions are shuffled to reduce ordering bias.
7. **Background async** – The matching job runs in Sidekiq to avoid blocking the web request.

After a successful match:
- A `Match` record is created.
- An introduction email is sent to both members (via `deliver_later`).
- The suggested meeting time (the overlap) is included in the email.

---

## Setup Instructions

### Prerequisites

- Ruby 3.3.3 (or compatible)
- PostgreSQL (>= 14)
- Redis (for Sidekiq)
- Bundler

### Installation

```bash
# Clone the repository
git clone https://github.com/your-org/we_match.git
cd we_match

# Install dependencies
bundle install

# Set up the database
rails db:create
rails db:migrate
rails db:seed   # creates sample groups, topics, members, and a match cycle

# Install JavaScript dependencies (if using importmaps, nothing extra)
# No need for yarn/npm – Rails 7+ uses importmap by default.
```

### Environment Variables

Create a `.env` file (or `config/application.yml` with Figaro) for sensitive keys:

```bash
# Required for Sidekiq web interface (basic auth optional)
SIDEKIQ_USERNAME=admin
SIDEKIQ_PASSWORD=secret

# Email configuration (production)
SMTP_ADDRESS=smtp.sendgrid.net
SMTP_USERNAME=apikey
SMTP_PASSWORD=your_sendgrid_api_key
```

For development, emails are captured by Letter Opener – no SMTP config needed.

---

## Running the Application

You need **three terminal sessions** for full local development.

### Terminal 1 – Rails server

```bash
rails server
# Access at http://localhost:3000
```

### Terminal 2 – Sidekiq worker

```bash
bundle exec sidekiq
```

### Terminal 3 – (Optional) Redis server

If Redis is not running as a service:

```bash
redis-server
```

### Access the application

- Main app: `http://localhost:3000`
- Sidekiq dashboard: `http://localhost:3000/sidekiq` (credentials if set)

---

## Background Jobs

| Job | Purpose |
|-----|---------|
| `RunMatchingJob` | Triggers `MatchingService.run` for a given cycle. Called from the "Run Matching" button. |
| Email delivery jobs | Created automatically via `deliver_later`. |

To monitor jobs, visit `/sidekiq` (add HTTP basic auth in production).

---

## Testing Emails

During development, emails are **not sent** to real addresses. Instead:

- **Letter Opener** opens a new browser tab with the email content whenever `deliver_later` or `deliver_now` is called.
- No additional configuration needed – emails are never sent to real inboxes.

If you prefer MailCatcher (web interface), you can switch the `development.rb` SMTP settings to port 1025 and run `mailcatcher`.

---

## Future Improvements

The following enhancements are planned for future releases:

- **Recurring cycle automation** – cron job to create cycles and trigger matching automatically.
- **Unmatched member notification** – email members who weren’t matched in a cycle.
- **Admin dashboard** – better UI for viewing match rates, popular topics, and submission trends.
- **Time zone support** – store user time zone and convert availability windows accordingly.
- **Idempotent matching** – guard against duplicate runs on the same cycle.
- **Match feedback** – allow members to rate or report introductions.
- **Topic limits** – restrict topic selections to a maximum (e.g., 3) per submission.
- **Calendar integration** – optional sync with Google Calendar.

---

## License

This project is proprietary and confidential. For internal use only.

---

## Authors

- Zeeshan Ikram – [GitHub](https://github.com/yourusername)

---

**WE Match** – because meaningful connections should be easy.