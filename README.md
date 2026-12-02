# WorldExplorerGO

**A real-world educational exploration app.**

Use the real map already on your phone. Overlay icons for real points of interest. Collect knowledge about trees, rare flowers, state flowers, rocks, bugs, landmarks, history, waterfalls, and more by going outside.

> Tagline: *"Gotta Learn 'Em All!"*

## Core Principle
**Nothing about the world is created.** The app uses the device’s actual map (Google Maps or OpenStreetMap) and simply places icon overlays / markers on real locations. All original work is in the meta-game layer: collection, quests, achievements, dashboard, guilds, and settings.

Built with **Flutter** for native iOS and Android. Unity can be considered later if the app takes off and richer AR/3D experiences become a priority.

## Current Status
Basic Flutter project structure scaffolded with navigation and screen stubs:
- Map screen (Google Maps + location)
- Dashboard
- Collection (ExplorerDex)
- Quests
- Achievements
- Guilds
- Settings

## Getting Started
1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Clone this repo.
3. Generate platform folders (if not present):
   ```bash
   flutter create . --org com.worldexplorergo --project-name world_explorer_go
   ```
4. Get packages:
   ```bash
   flutter pub get
   ```
5. Add your Google Maps API key (Android & iOS).
6. Run:
   ```bash
   flutter run
   ```

## Project Structure
```
lib/
  main.dart                  # App entry + bottom navigation
  screens/
    map_screen.dart          # Real map + POI overlays
    dashboard_screen.dart
    collection_screen.dart
    quests_screen.dart
    achievements_screen.dart
    guilds_screen.dart
    settings_screen.dart
  models/
    poi.dart
assets/
docs/
```

## Tech Stack
- **Flutter** (iOS + Android)
- Map: `google_maps_flutter`
- Location: `geolocator`
- State: Provider (can upgrade to Riverpod)
- Backend (planned): Supabase for users, collections, quests, guilds
- POI data: OpenStreetMap Overpass, iNaturalist, custom datasets

## Roadmap
- [x] Project structure & navigation
- [ ] Dynamic POI markers from real data sources
- [ ] Collection system + local storage
- [ ] Quests & achievements
- [ ] Guilds
- [ ] Supabase integration
- [ ] Offline support
- [ ] Content management

See `docs/DESIGN.md` and `docs/ARCHITECTURE.md` for full design and scaling plan.

**Real world. Real map. Real learning.**
