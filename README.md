
# ClipURL

ClipURL is a Rails-based URL shortening service with geolocation and analytics features. Shorten long URLs, view click analytics, and manage your links through a clean, modern interface.

## Features

- **URL Shortening**: Shorten long URLs for easier sharing.
- **Geolocation**: Tracks visitor location using IP-based geolocation.
- **User Authentication**: Sign up and log in with Devise to manage your URLs.
- **Analytics**: View click counts, geographic distribution, and visit history for each link.
- **URL Management**: View, copy, and delete your shortened URLs.
- **Pagination**: Handles large numbers of URLs with paginated views.

## Setup

### Prerequisites

- Ruby 3.x
- Rails 8.x
- PostgreSQL
- Redis (for Sidekiq)
- Node.js + Yarn

### 1. Install Dependencies

```bash
chmod +x bin/render-build.sh
bin/render-build.sh
```

This will install Yarn packages, Ruby gems, precompile assets, and run database migrations.

### 2. Environment Variables

Copy the example and fill in your values:

```bash
cp .env.example .env
```

```
POSTGRES_PASSWORD=your_postgres_password
URL_SHORTENER_DATABASE_PASSWORD=your_db_password
ABSTRACT_API_KEY=your_abstract_api_key
REDIS_URL=redis://localhost:6379/0
```

The geolocation feature requires an API key from [Abstract API](https://www.abstractapi.com/api/ip-geolocation-api). The app works without it — geolocation will simply be skipped.

### 3. Database Setup

```bash
bundle exec rails db:create db:migrate
```

Optionally seed with test data:

```bash
bundle exec rails db:seed
```

### 4. Start the Server

```bash
bundle exec rails server
```

Visit `http://localhost:3000`.

### 5. Background Jobs (Optional)

For background processing with Sidekiq:

```bash
bundle exec sidekiq
```

## Tech Stack

- Ruby on Rails 8
- PostgreSQL
- Redis + Sidekiq
- Tailwind CSS
- Devise (authentication)
- Turbo + Stimulus (Hotwire)
- Chartkick (analytics charts)

## License

MIT
