# WorldExplorerGO — Design Overview

## Vision
Turn everyday walks into learning adventures. Users build a personal museum of the real world by exploring, photographing, and discovering facts about nature, history, and geography.

## Core Screens
1. **Map Screen** — Live GPS map with POI markers (color-coded by category: green=flora, blue=water, brown=geology, gold=history, etc.). Tap to navigate or get info.
2. **AR / Camera Screen** — Point at real object. Overlay name + rarity. Capture to collect. Optional 3D model preview.
3. **ExplorerDex** — Grid or list of collected entries. Cards show photo, scientific/common name, facts, location found, rarity, quiz progress.
4. **Profile / Badges** — Level, XP, streaks, completed regions, achievements.
5. **Nearby / Challenges** — Daily "find a waterfall" or "visit a museum" missions.

## Collection Mechanics
- Entries unlocked by:
  - Visiting a geofenced POI (for landmarks/history)
  - Successful photo identification (for living things / rocks)
  - Completing a short quiz about the subject
- Rarity based on how uncommon the find is in the user's area or globally.
- Duplicate finds can grant XP or "shiny" variants (special photo conditions).

## Educational Layer
Every entry includes:
- Short description + 3-5 fun facts
- Scientific classification (where applicable)
- Related entries
- External links (Wikipedia, iNaturalist)
- Optional quiz questions

## Privacy & Safety
- Location data is used only for gameplay and never sold.
- Photo uploads optional; local-first preferred.
- No public chat by default.
- Age-appropriate content filters.

## Monetization (Optional / Future)
- Free core experience
- Premium: offline packs, extra challenges, cosmetic avatar items, remove ads (if any)
- Partnerships with museums / tourism boards for sponsored content
