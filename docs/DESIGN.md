# WorldExplorerGO — Design Overview

## Core Principle
Use the phone’s real map. Add only icon overlays for points of interest. All original development effort goes into the player systems: dashboard, collection, quests, achievements, guilds, and settings.

## Map Layer
- Base map comes from the device (Google Maps or Apple Maps via Flutter plugins, or OpenStreetMap).
- Custom markers/icons are placed on top for educational POIs.
- Markers are data-driven and loaded dynamically based on the user’s location and zoom.
- Categories and examples:
  - Flora: flowerbeds, rare flowers, state flowers, tree species
  - Geology: rock outcrops, mineral sites
  - History: monuments, museums, historic markers
  - Geography: waterfalls, viewpoints, parks
- Tapping a marker shows a bottom sheet with info, distance, and a "Collect" action.

## Screens to Build
1. **Map Screen** — Real map + POI icon overlays. Primary exploration view.
2. **Dashboard** — Home hub: current level/XP, active quests, recent collections, nearby highlights, guild status.
3. **Collection (ExplorerDex)** — Personal album of discovered items. Filter by category, rarity, region. Card view with photo (user or stock), facts, and discovery details.
4. **Quests** — Active and available challenges (daily, weekly, location-specific, guild).
5. **Achievements** — Badge gallery and progress trackers.
6. **Guilds** — Create/join groups, shared goals, member list, guild chat or announcements (optional).
7. **Settings** — Map preferences, notification controls, privacy (location sharing), account, about.

## Collection Mechanics
- Collect by reaching a POI marker and confirming (or optional photo).
- Each collection entry stores: name, category, location found, timestamp, rarity, associated quest progress.
- Rarity can be influenced by how uncommon the real-world feature is (e.g., state flower outside its normal range, rare species).

## Quests & Achievements
- Quests are goal lists: "Collect 5 different flower types", "Visit 3 historic sites this week", "Find the state flower".
- Achievements unlock for milestones and are displayed as badges.
- Both systems feed XP and dashboard stats.

## Guilds
- Lightweight social layer for shared quests or regional challenges.
- Optional leaderboards within guild or globally.

## Data Sources for POIs
- OpenStreetMap (Overpass) for general landmarks, parks, historic sites
- iNaturalist or curated datasets for flora (including state flowers)
- OpenTripMap for attractions
- Custom admin-curated lists for special educational points

## Privacy
- Location used only for nearby POI display and collection verification.
- Users control what is shared with guilds.
- Local-first storage preferred where possible.
