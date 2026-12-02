# Recommended Architecture for Scalable Education Platform

## Why This Stack
WorldExplorerGO starts as a location-based collection game but is designed to grow into a full education and learning platform (quests, progress tracking, guilds, curriculum alignment, teacher tools, analytics).

**Primary recommendation: Flutter + Supabase**

### Frontend: Flutter
- Single codebase for native-quality iOS and Android.
- Excellent custom UI for dashboard, collection cards, quests, achievements.
- Strong, mature map plugins (`google_maps_flutter`, `mapbox_maps_flutter`, or `flutter_map`).
- Good performance with Impeller renderer.
- Offline-first patterns are well supported.
- Can later expand to web (admin dashboard) and desktop if needed.

### Backend: Supabase (PostgreSQL)
- Relational model fits users, collections, quests, achievements, guilds, memberships, and progress perfectly.
- Predictable pricing that scales better than per-document billing at education-platform volumes.
- Row Level Security for safe multi-user and guild data.
- Realtime for guild updates.
- Open-source with self-host option for future control or compliance needs.
- Easy admin access via SQL or built-in dashboard.

**Alternative:** Firebase if you prioritize absolute fastest mobile offline sync and are already deep in the Google ecosystem. Move to Supabase (or hybrid) once relational complexity or costs grow.

## Architecture Principles
1. **Feature-first Clean Architecture** in Flutter (presentation / domain / data layers per feature).
2. **Offline-first**: Local database (Drift, Isar, or Hive) for collections, quest progress, and cached POIs. Sync when online.
3. **Content-driven**: Educational facts, quest definitions, POI enrichments, and achievement rules live in the backend so they can be updated without app releases.
4. **Map as overlay only**: Device map is the base; app only manages markers and interaction logic.
5. **Progressive enhancement**: Start simple, add teacher dashboards, learning analytics, AI personalization, and multi-tenancy (schools) later.

## Suggested Project Structure (Flutter)
```
lib/
  features/
    map/
    collection/
    quests/
    achievements/
    guilds/
    dashboard/
    settings/
  core/
    models/
    services/
    utils/
  data/
    repositories/
    datasources/   # local + remote
```

## Scaling Path
| Phase | Focus | Stack Additions |
|-------|-------|-----------------|
| MVP | Map overlays + collection + basic quests | Flutter + Supabase |
| Growth | Guilds, achievements, offline, push notifications | Local DB, better caching |
| Platform | Teacher/parent tools, analytics, curriculum packs | Admin web (Flutter Web or separate), analytics |
| Enterprise | Schools, compliance, advanced AI learning paths | Self-host option, dedicated services |

## Maps
- Start with `google_maps_flutter` for quality and familiarity.
- Switch or add Mapbox if you need heavy offline tiles, custom styling, or better control at scale.

## Key Non-Functional Requirements for Education Scale
- Privacy & consent (especially if younger users).
- Progress export / reporting.
- Content moderation and curation tools.
- Performance on mid-range Android devices.
- Graceful offline experience.

This architecture keeps the initial build fast while giving a clear path to a full learning platform.
