# ATELIER

Luxury e-commerce **UI prototype** built with Flutter: dark “Obsidian Gallery” aesthetic, gold accents, editorial imagery, and premium modules (Vault, Concierge, Membership, AR fitting room) alongside a full **browse → product → cart → checkout** path.

> **Note:** Catalog, auth, and payments are **demonstration / mock** unless you connect a backend. Images load from CDN URLs in `lib/src/data/*_showcase.dart` files.

## Run

```bash
flutter pub get
flutter run -d windows
```

Other targets: `flutter devices` then `flutter run -d <id>` (Chrome, Android, iOS).

## Project layout (screens)

| Area | Screens |
|------|---------|
| Auth | Login, Register, Forgot password, Sign out |
| Brand | The Atelier Story |
| Main shell (tabs) | Home, Search & Discover, Wishlist, Profile |
| Shop | Product list, Product detail |
| Premium | The Vault, Concierge, Membership, AR Fitting Room |
| Cart | Cart, Checkout |

**Debug (development only):** On the Login screen, **Screen index (debug)** opens a list of routes for QA. Route: `/debug-routes`.

## Windows / desktop UI

Chrome layers avoid heavy `BackdropFilter` where solid translucency is enough, so text and imagery stay **sharp** on Windows.

## Brand swap (for resale / clients)

1. **Name & copy** — Search/replace `ATELIER` in UI strings (or centralize later).
2. **Colors** — `lib/src/theme/app_theme.dart` (`ColorScheme` and scaffold background).
3. **Images** — Replace URLs in `lib/src/data/*_showcase.dart` and screen-specific showcase files.

## Analysis & tests

```bash
flutter analyze
flutter test
```

## License

Private / unpublished (`publish_to: none` in `pubspec.yaml`). Adjust for your distribution model.
