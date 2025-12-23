# One Cask (Pixelfield assessment)

Flutter app that follows the provided splash → welcome → sign-in → collection → details flow, built with BLoC and offline-first caching over mock JSON data.

## Stack & packages
- `flutter_bloc` + `equatable` for state and value types
- `go_router` for routing (ShellRoute tabs + root-level detail route)
- `connectivity_plus` to gate network fetches
- `hive` + `hive_flutter` for offline cache
- `flutter_svg` for tab icons

## Architecture
- Feature-first layout under `lib/features` (splash, onboarding, auth, collection, details, scan/shop/settings placeholders)
- Shared theming/components in `lib/core` and `lib/common`
- Data: asset “remote” JSON + Hive cache via repository abstraction
- Routing: `core/routes/app_router.dart` uses ShellRoute for bottom tabs (scan/collection/shop/settings) and a root-level details route to hide the bottom bar on detail

## Data & offline
- Mock dataset at `assets/data/mock_collection.json` (includes extended bottle fields: country, type, filled, bottled, size, finish, tasting notes, image)
- App loads cache first, then refreshes when online; offline banner shown when serving cached data
- Pull-to-refresh on collection triggers a refresh fetch

## UI notes
- Flow: splash → welcome → login → tabbed home (collection default) → detail
- Collection: grid cards, pull-to-refresh, offline/refresh banners
- Details: hero image, status header, chips, tabbed content (details/tasting/history), CTA; bottom bar hidden on detail

## Run it
```bash
flutter pub get
flutter run
```

## Run it
```bash
flutter pub get
flutter run
```

## Tests
`flutter test` runs a simple widget smoke test on the splash screen.
