
# Product Requirements Document (PRD) — Bird or Plane

## 1. Executive Summary
**Bird or Plane** is an iOS app blending **gamification and aviation tracking**. Inspired by *Sky Guide* and *FlightRadar24*, it allows users to point their phone at the sky (via AR) or explore a stylized map to identify airplanes in real-time. Users can track history, unlock achievements, and compare progress socially.

The app’s mission: make aviation data **fun, social, and engaging** while maintaining the integrity of accurate flight tracking.

---

## 2. Goals & Success Criteria
- **Core Mission:** Gamified plane spotting + accurate tracking.  
- **Audience:** Casual travelers, young adults, aviation hobbyists.  
- **KPIs:** DAU/MAU, planes spotted per user, retention via achievements + social features, eventual monetization conversion.

---

## 3. User Personas
1. **Casual Traveler (25–35):** Wants fun, easy plane spotting while traveling.  
2. **Young Adult Hobbyist (18–30):** Collects achievements, uses AR, competes on leaderboards.  
3. **Light Aviation Enthusiast (30–45):** Wants accurate real-time data and rich history.

---

## 4. Features

### MVP (V1)
- **Explore (Stylized Map):** Tap planes on a live map.  
- **AR View (ARKit):** Point phone, identify aircraft in real-time.  
- **Flight Data:** Origin, destination, airline, type, speed, altitude.  
- **History:** Unlimited log of planes the user actively clicked.  
- **Achievements:**  
  - By plane type (e.g., A380, 747)  
  - By airline (e.g., Lufthansa, Delta)  
  - By rare finds (military, private jets, unique aircraft)  
- **Account Creation:** Apple, Google, email.  
- **Onboarding:** Ask favorite plane + airline (used for push notifications).  
- **UI/UX:** Minimal, sleek design; 4-tab navigation hidden by default.  
- **Safety Warning:** First-time AR use prompt (“Be safe outdoors”).

### Future (V2+)
- Social graph (follow, compare, share).  
- Leaderboards (daily/weekly/all-time).  
- Push notifications (favorite plane spotted, missing achievements, rare finds).  
- Global map view (like FlightRadar24).  
- Android version.  
- Monetization tiers.

---

## 5. User Stories (MVP)
- *As a user*, I can point at the sky and see plane info in AR.  
- *As a user*, I can tap planes on a map to view flight data.  
- *As a user*, I can track all planes I’ve spotted in my history.  
- *As a user*, I can unlock achievements when spotting new planes/airlines.  
- *As a user*, I can sign in with Apple, Google, or email.  
- *As a user*, I can set favorite planes/airlines during onboarding.

---

## 6. Technical Architecture & Infrastructure

### Frontend (iOS App)
- Language: **Swift + SwiftUI**.  
- AR: **ARKit + CoreLocation + CoreMotion**.  
- Map: **MapKit** with minimal stylized overlays.  
- State: **Combine / Swift Concurrency** for real-time updates.  
- Local cache: Core Data/SQLite for history & achievements (offline view).

### Authentication
- **Supabase Auth**: Apple, Google, email/password.  
- RLS (Row-Level Security) ensures users only access their own history.

### Database (Postgres via Supabase)
Tables:  
- `users`: account info, favorites.  
- `spots`: every plane the user clicked (with flight + timestamp).  
- `airlines`, `aircraft_types`, `flights`: reference data.  
- `achievements`, `user_achievements`.  
- `follows`: for social graph.  
- `notifications_preferences`: opt-in/out, quiet hours.

Indexes:  
- Location indexes (`spots.location_point`) for geo queries.  
- Leaderboard materialized views for performance.

### Backend
- **Supabase Edge Functions** (Deno):  
  - Proxy calls to external flight-data APIs (hide API keys).  
  - Normalize responses (lat, lon, alt, heading, type, airline).  
  - Achievement engine (update stats when a new spot is logged).  
  - Leaderboard aggregation (scheduled).  
- Caching: TTL of ~5–10 seconds on nearby flights to cut API costs.  
- Future scaling: Cloudflare Workers for global caching.

### Flight Data Provider
- Integrate with **ADS-B Exchange / OpenSky / FlightAware APIs**.  
- App calls → Edge Function → flight API → normalized JSON back to app.  
- Cached snapshots for “planes around you” + live fetch when tapping for detail.

### Notifications
- Provider: **OneSignal** (easy segmentation) or **Firebase Cloud Messaging for APNs**.  
- Use cases:  
  - Favorite plane/airline spotted nearby.  
  - Reminder of missing achievements.  
  - Rare plane alert.

### Storage & CDN
- Supabase Storage for icons, badges, and assets.  
- CDN delivery for performance.

### Analytics & Monitoring
- **Sentry** for crashes.  
- **Amplitude** for user behavior (spots, AR sessions, achievement unlocks).

### Privacy
- Collect only necessary location data.  
- Opt-in consent for notifications.  
- iOS App Store privacy disclosures (Location, Identifiers, Usage Data).  
- Right to delete/export data handled by Edge Function endpoint.

---

## 7. Design
- **Visual style:** Minimal + fun, inspired by Robinhood (professional sleek) and Sky Guide (immersive).  
- **Navigation:** 4-tab bar: *Explore*, *History*, *Achievements*, *Profile*. Hidden until tapped.  
- **Animations:** Smooth plane motion, badges unlocking.  
- **Default dark mode** for immersive experience.

---

## 8. Monetization
- **MVP:** Free, full flight data.  
- **Future:**  
  - Subscription: $5/month for advanced stats, global map, custom alerts.  
  - One-time unlock ($15–20) for lifetime access.  
  - Cosmetic/gamification packs (skins, badges).

---

## 9. Competitive Landscape
- **Sky Guide:** immersive AR exploration.  
- **FlightRadar24:** serious aviation tracker.  
- **Pokémon Go:** gamified collection.  

Bird or Plane differentiates by combining **AR spotting + social competition + achievements**.

---

## 10. Roadmap

### V1 (MVP)
- Stylized map + AR view.  
- Plane data via external API.  
- History tracking + stats.  
- Achievements.  
- Account creation + onboarding favorites.  
- Minimal design.

### V2
- Social features: follows, leaderboards, sharing.  
- Push notifications.  
- Expanded global flight map.  
- Android release.

### V3
- Gamification packs + events.  
- Offline support (cached snapshots).  
- Deeper flight data (aircraft age, photos).  
- Community challenges.

---

## 11. Open Questions
- Which flight data provider best balances **cost, accuracy, and SLA**?  
- Should **social features** be MVP or reserved for V2?  
- Monetization strategy: **subscription-first** or **lifetime unlock-first**?
