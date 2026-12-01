# WorldExplorerGO

**A Pokémon GO-style real-world educational exploration app.**

Collect real-world knowledge by going outside, visiting museums, photographing waterfalls, identifying trees, rocks, bugs, historical landmarks, and more. Globally available, native iOS & Android.

> Tagline: *"Gotta Learn 'Em All!"*

## Core Concept

Instead of catching fictional creatures, players explore the real world to "collect" educational entries:

- **Flora**: Trees, plants, flowers (by photo ID or location)
- **Fauna**: Bugs, insects, birds, animals
- **Geology**: Types of rocks, minerals, formations
- **History & Culture**: Landmarks, museums, historical sites, monuments, battlefields
- **Geography**: Waterfalls, rivers, mountains, viewpoints, parks
- **And more**: Architecture, street art, ecosystems, etc.

### Gameplay Loop (Pokémon GO Inspired)
1. Open the map → See nearby "spawns" or Points of Interest (POIs) based on real OpenStreetMap / OpenTripMap data.
2. Walk to the location (GPS + navigation).
3. Use the AR camera or photo mode to "scan" / photograph the subject.
4. AI or community identification (integrate iNaturalist, Google Vision, or custom models).
5. Unlock the entry in your personal **ExplorerDex** (Pokédex-style collection).
6. Read facts, take quizzes, earn XP, badges, streaks, and rare finds.
7. Visit museums or special sites for bonus content / events.

**No combat.** Pure exploration, discovery, learning, and collection. Family-friendly, educational.

## Key Features
- Real-time map with custom POI overlays (historical, natural, educational)
- AR view for placing virtual labels or 3D models on real objects
- Camera-based identification (plants, bugs, rocks, landmarks)
- Personal collection album with rarity tiers (Common → Legendary finds)
- Badges, achievements, daily/weekly challenges, city/region completion
- Offline maps and cached content for remote areas
- Social/sharing: Share discoveries, leaderboards (optional, privacy-first)
- Events at real museums, parks, and heritage sites
- Multilingual support, global coverage
- Accessibility options

## Tech Stack Recommendation
**Primary: Flutter** (single codebase for native-feeling iOS & Android)

- Maps: `google_maps_flutter` or `flutter_map` + OpenStreetMap tiles
- GPS / Location: `geolocator`, `geocoding`
- AR: `ar_flutter_plugin` or ARCore/ARKit via platform channels
- Camera & ML: `camera`, `google_ml_kit` or TensorFlow Lite for on-device ID
- Backend: Firebase (Auth, Firestore for user collections, Cloud Functions) or Supabase
- APIs:
  - **OpenStreetMap / Overpass API** — free POIs (historic, natural, tourism)
  - **OpenTripMap API** — attractions, museums, natural features
  - **iNaturalist API** — species identification & data (perfect for flora/fauna)
  - Wikipedia / Wikidata — facts and images
  - Optional: Google Places, Mapbox

Alternative: Unity + AR Foundation + Mapbox for heavier 3D/AR experiences.

## Asset Repositories & Sources (Free / Open)
We need low-poly / stylized 3D models, icons, UI, and sounds for the collection cards, map markers, and AR overlays.

### 3D Models (Nature, Trees, Rocks, Insects)
- **Kenney Nature Kit** (CC0) — 330 trees, rocks, foliage, outdoor props: https://kenney.nl/assets/nature-kit
- **Quaternius Nature Packs** (CC0) — stylized trees, rocks
- **CC0Tree** — growing library of low-poly nature assets: https://github.com/skywolfgamestudios/CC0Tree
- **Vinish.dev**:
  - Free Insect 3D Models (rigged/animated, CC BY 4.0): https://vinish.dev/free-3d-models/insects
  - Butterflies & Moths: https://vinish.dev/free-3d-models/butterflies-and-moths
  - Low Poly Nature: https://vinish.dev/free-3d-models/low-poly-nature
- Sketchfab CC0 models, OpenGameArt, Poly Pizza

### UI / Icons / 2D
- Kenney UI packs, Game Icons (CC0)
- Flutter Material / Cupertino + custom themed assets

### Data / Content
- OpenStreetMap (ODbL) via Overpass
- iNaturalist observations & taxonomy
- Wikipedia / Wikimedia Commons images
- OpenTripMap POIs

**License note**: Prefer CC0 or CC-BY. Track attributions in `ASSETS.md`.

## Project Structure (Flutter)
```
lib/
  main.dart
  models/          # ExplorerEntry, Collection, User
  screens/         # MapScreen, CameraScan, DexScreen, Profile
  services/        # LocationService, MapService, IdentificationService, ApiService
  widgets/
assets/
  models/          # 3D GLB/FBX
  images/
  icons/
docs/
  DESIGN.md
  API_INTEGRATIONS.md
```

## Getting Started
1. Clone the repo
2. Install Flutter SDK
3. `flutter pub get`
4. Add API keys (Google Maps, Firebase, etc.) in `.env` or platform configs
5. Run on device (GPS + camera required)

## Roadmap
- [ ] MVP: Map + GPS + basic POI list from Overpass + photo capture + local collection
- [ ] Integrate iNaturalist or ML Kit for identification
- [ ] AR mode
- [ ] Full ExplorerDex UI with cards and facts
- [ ] Badges, XP, challenges
- [ ] Backend sync
- [ ] Museum partnerships / special events
- [ ] Offline support

## Contributing
This is an open educational project. PRs welcome for features, assets (with licenses), translations, and content curation.

## Inspiration
- Pokémon GO (gameplay loop)
- Seek by iNaturalist (species discovery)
- Snappit, Scout, Nature Wonders apps
- Citizen science (iNaturalist, eBird)

---

**Built for curiosity, outdoors, and lifelong learning.**

Repository: https://github.com/Hunting-Fishing/WorldExplorerGO
