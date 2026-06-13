# Gamelogger

<table>
  <tr>
    <td><img src="docs/library_screenshot.png" alt="Library view" /></td>
    <td><img src="docs/game_view_screenshot.png" alt="Game detail view" /></td>
  </tr>
</table>

A full-stack game library tracker built with Ruby on Rails 8. Gamelogger automatically syncs your Steam library, tracks playtime, and lets you rate, review, and organize your backlog. No manual game entry required.

**Live site:** [gamelogger.net](https://gamelogger.net)

## Features

- **Steam library sync** — Connect your Steam ID and automatically import your full game library, including playtime, via the Steam Web API
- **Backlog tracking** — Organize games by status: backlog, playing, completed, dropped, or want to play
- **Ratings & reviews** — Rate games on a 5-star scale and write personal reviews
- **User authentication** — Secure sign up and sign in with email confirmation (Devise)
- **Responsive UI** — Clean, dark-themed interface built with Tailwind CSS

## Tech Stack

- **Backend:** Ruby on Rails 8
- **Database:** PostgreSQL
- **Authentication:** Devise (with email confirmation)
- **Frontend:** Tailwind CSS, ERB templates
- **Email:** Resend (transactional email for account confirmation)
- **Hosting:** Railway
- **External API:** Steam Web API (IPlayerService/GetOwnedGames)

## Data Model

```
User
 └─ has_many :user_games
 └─ has_many :games, through: :user_games

Game
 └─ has_many :user_games
 └─ has_many :users, through: :user_games

UserGame (join table)
 ├─ belongs_to :user
 ├─ belongs_to :game
 ├─ status (enum: backlog, playing, completed, dropped, want_to_play)
 ├─ rating (1-5)
 ├─ review
 ├─ playtime_minutes
 └─ source (e.g. "steam")
```

Games are shared records across all users, while `UserGame` stores each user's personal data — status, rating, review, and playtime — for that game.

## Steam Sync

Gamelogger uses Steam's public Web API to fetch a user's owned games:

```
GET https://api.steampowered.com/IPlayerService/GetOwnedGames/v0001/
```

A user's Steam profile and game library must be set to **Public** for sync to work. The `SteamSyncService` fetches the user's library and upserts each game — running sync multiple times updates playtime without creating duplicates.

## Getting Started Locally

### Prerequisites

- Ruby 3.4.x
- Rails 8
- SQLite (development)
- A Steam Web API key ([get one here](https://steamcommunity.com/dev/apikey))

### Setup

```bash
git clone https://github.com/yme11ow/GameLogger.git 
cd gamelogger
bundle install
rails db:migrate
```

### Environment Setup

Add your Steam API key to Rails credentials:

```bash
rails credentials:edit
```

```yaml
steam_api_key: YOUR_STEAM_API_KEY
```

### Email (Development)

In development, confirmation emails are intercepted by `letter_opener_web` instead of being sent. View them at:

```
http://localhost:3000/letter_opener
```

### Run the App

```bash
bin/dev
```

Visit `http://localhost:3000`.

## Deployment

Gamelogger is deployed on [Railway](https://railway.app) with:

- PostgreSQL for the production database
- A custom domain (`gamelogger.net`)
- [Resend](https://resend.com) for transactional email (account confirmation)

Environment variables required in production:

| Variable | Description |
|---|---|
| `DATABASE_URL` | PostgreSQL connection string (provided by Railway) |
| `SECRET_KEY_BASE` | Rails secret key |
| `RAILS_MASTER_KEY` | Decrypts `credentials.yml.enc` (Steam API key) |
| `RESEND_API_KEY` | Resend API key for sending emails |

## Roadmap

Potential future additions:

- PlayStation Network (PSN) library sync
- Xbox library sync
- IGDB integration for game metadata, descriptions, and global ratings
- Game search and discovery
- Social features (following friends, activity feed)

