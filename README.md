# WorldExplorerGO

**A Pokémon GO-style real-world educational exploration app.**

Use the real map already on your phone. Overlay icons for real points of interest. Collect knowledge about trees, rare flowers, state flowers, rocks, bugs, landmarks, history, waterfalls, and more by going outside.

> Tagline: *"Gotta Learn 'Em All!"*

## Core Principle
**Nothing about the world is created.** The app uses the device’s actual map (Google Maps, Apple Maps, or OpenStreetMap) and simply places icon overlays / markers on real locations. All the original work is in the meta-game layer: collection, quests, achievements, dashboard, guilds, and settings.

### What the app adds
- Icon overlays on the live map for educational POIs
- User dashboard
- Personal collection (ExplorerDex)
- Quests & challenges
- Achievements & badges
- Guilds / groups
- Settings & profile

## Gameplay Loop
1. Open the map → See real-world map with overlaid icons for nearby flowerbeds, trees, historical sites, waterfalls, etc.
2. Walk to the marker.
3. Interact (photo, check-in, or simple confirmation) to collect the entry.
4. Unlock it in your collection, earn XP, progress quests, and unlock achievements.
5. Join or form guilds for group challenges.

Examples of POIs:
- Flowerbeds containing rare or state flowers
- Specific tree species
- Geological formations / rock types
- Historic landmarks and museums
- Waterfalls, viewpoints, parks

## Key Features to Build
- **Map with POI overlays** — Live map + custom markers pulled from OpenStreetMap, OpenTripMap, iNaturalist, or curated lists (state flowers, etc.)
- **Dashboard** — Level, recent finds, active quests, nearby highlights
- **Collection** — Card-style album of everything you’ve discovered
- **Quests & Challenges** — Daily/weekly/location-based goals
- **Achievements** — Badges for milestones, rare finds, region completion
- **Guilds** — Groups, shared goals, leaderboards
- **Settings** — Preferences, privacy, notifications, map style

## Tech Stack
**Flutter** (iOS + Android)

- Map: `google_maps_flutter` (or `flutter_map` for OSM) — pure overlay of icons on the real map
- Location: `geolocator`
- Camera (optional for verification): `camera`
- Backend: Firebase / Supabase for user data, collections, guilds, quests
- Data sources: Overpass API (OSM), OpenTripMap, iNaturalist, custom datasets for state flowers etc.

## Asset Needs
Minimal 3D world assets required. Focus on:
- Custom map marker icons (SVG/PNG) for categories (flower, tree, rock, historic, water, etc.)
- Collection card UI
- Dashboard and quest UI elements
- Achievement badge graphics

See `ASSETS.md` for free icon and UI sources.

## Project Structure (Flutter)
```
lib/
  main.dart
  models/
  screens/
    map_screen.dart          # Real map + POI overlays
    dashboard_screen.dart
    collection_screen.dart
    quests_screen.dart
    achievements_screen.dart
    guilds_screen.dart
    settings_screen.dart
  services/
    poi_service.dart         # Fetch & filter POIs
    user_service.dart
    quest_service.dart
assets/
  icons/                     # Marker icons
  badges/
docs/
```

## Roadmap
- [ ] Map screen with real map + dynamic POI icon overlays
- [ ] Basic collection storage and UI
- [ ] Dashboard
- [ ] Quests and achievements system
- [ ] Guilds
- [ ] Settings
- [ ] Integration with state flower / rare plant datasets

---

**Real world. Real map. Real learning.**

Repository: https://github.com/Hunting-Fishing/WorldExplorerGO
