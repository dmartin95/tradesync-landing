# TradeSync Landing Page

Public-facing marketing website for [TradeSync](https://tradesync.app) — the business management platform built for contractors and small businesses.

Built with **Flutter Web**.

## Getting Started

### Prerequisites

- Flutter SDK >= 3.4.0 (with web support enabled)

### Setup

```bash
# Generate web platform files (first time only)
flutter create . --platforms=web

# Install dependencies
flutter pub get

# Run in Chrome
flutter run -d chrome
```

### Build for Production

```bash
flutter build web --release
```

The output will be in `build/web/`.

## Deployment

### Railway

Deploy the `build/web` output as a static site on Railway.

### Vercel

```bash
vercel --prod build/web
```

### Firebase Hosting

```bash
firebase deploy --only hosting
```

## Project Structure

```
lib/
  core/
    theme/          # Colors and Material theme
    constants/      # App-wide constants (copy, links, etc.)
  routes/           # go_router configuration
  screens/          # Full page screens
  widgets/          # Shared reusable widgets
assets/
  images/           # Static images
  icons/            # Icon assets
```

## Contact

hello@tradesync.app
