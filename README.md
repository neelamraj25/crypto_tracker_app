# Crypto Tracker

A polished Flutter portfolio project for following cryptocurrency markets. It presents live market data, trending assets, coin-level details, saved favourites, cached offline data, and an English/Hindi interface.

## Highlights

- Starts directly on the **Markets** screen for a fast first impression.
- Displays market-cap and 24-hour volume overview, plus a horizontally scrollable trending section.
- Opens a detailed asset view from both the market list and Trending cards.
- Searches by coin name or symbol and provides a clear **No results** state.
- Lets users save favourite coins locally.
- Caches data locally and communicates when cached/offline data is being shown.
- Offers English and Hindi from the three-dot language menu without leaving the Markets screen.
- Supports pull-to-refresh and paginated market lists.

## Screenshots

<!-- Add real release-build captures here before publishing. Suggested size: 390 × 844. -->

| Markets overview | Search empty state | Coin details |
| --- | --- | --- |
| `docs/screenshots/markets-overview.png` | `docs/screenshots/search-no-results.png` | `docs/screenshots/coin-details.png` |

## Tech stack

- **Flutter** and Material Design
- **BLoC / Cubit** for presentation state and localization preference
- **Hive** for cached market data, favourites, and language preference
- **GetIt** for dependency injection
- **HTTP** for public market-data API requests
- **Connectivity Plus** for offline detection
- **Cached Network Image** for remote coin artwork

## Architecture

The app follows a feature-first, clean-architecture-inspired structure:

```text
lib/
├── core/                 # DI, theme, network utilities, shared helpers
├── features/
│   ├── market/
│   │   ├── data/         # API and Hive data sources, repository implementation
│   │   ├── domain/       # entities, repository contract, use cases
│   │   └── presentation/ # BLoC, screens, and widgets
│   └── coin_detail/      # coin detail data, domain, and presentation layers
├── settings/             # locale persistence and language selection
├── l10n/                 # English and Hindi ARB translations
└── main.dart
```

## Run locally

### Prerequisites

- Flutter SDK `3.7.2` or newer
- A device, simulator, or browser supported by Flutter

### Installation

```bash
git clone https://github.com/neelamraj25/crypto_tracker_app.git
cd crypto_tracker_app
flutter pub get
flutter run
```

## Quality checks

```bash
flutter analyze
flutter test
```

## Demo checklist

For a short portfolio demo, show the Markets screen, open a Trending card, switch the language from the three-dot menu, and enter a search with no matches. This demonstrates navigation, localization, persistence, and empty-state handling in under a minute.

## Notes

- Market prices are informational and should not be treated as financial advice.
- This repository is a portfolio project and does not contain confidential client or hiring-assignment material.
