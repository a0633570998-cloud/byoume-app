# Byoume Android

Flutter starter project for Byoume: Anime/Manga discovery, social community, creator support, Anime Quiz, and the Thai folklore social-deduction game "เสือสมิง กับ อังกอร์".

## Included in this starter

- Dark purple/blue visual system
- Five-tab app shell: Home, Explore, Create, Games, Profile
- Feed and story UI sample
- Anime/manga discovery sample data
- Create-content menu
- Working local Anime Quiz demo (3 sample questions)
- Tiger game lobby setup screen (prototype only)
- Profile and Battle Pass preview
- Initial Supabase SQL schema

## Requirements

- Flutter stable SDK
- Android Studio and Android SDK
- Android device or emulator

## Run

```bash
flutter pub get
flutter run
```

## Build Android APK

```bash
flutter build apk --release
```

## Build Google Play App Bundle

```bash
flutter build appbundle --release
```

Output:
- `build/app/outputs/flutter-apk/app-release.apk`
- `build/app/outputs/bundle/release/app-release.aab`

## Supabase setup

1. Create a Supabase project.
2. Review `supabase/schema.sql`.
3. Configure Row Level Security (RLS) and policies before production.
4. Run the app with:

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
```

Only use the public anon key in the client. Never put the Supabase `service_role` key in an Android app.

## Important implementation status

This is a real Flutter source project and a runnable UI prototype, not a production-ready social network yet.

The following still require backend and production implementation:
- Email/social sign-in, account recovery, account deletion
- Real posts, image/video uploads, likes, comments, follows and stories
- Private/group chat and read receipts
- Creator verification workflow
- Official-link verification and licensed metadata provider integration
- Real-time multiplayer game server, hidden roles, night/day turns, voting and bot AI
- Anime quiz question bank, difficulty progression and anti-cheat
- Battle Pass points, subscriptions and Google Play Billing
- Push notifications, moderation queues, block/report tools
- Privacy policy, terms, Data Safety and security review

## Recommended next milestones

1. Backend authentication + profile + RLS policies
2. Posts/media storage + feed
3. Comments, likes, follows, boards
4. Creator support and verification
5. Messaging and notifications
6. Server-authoritative multiplayer game
7. Quiz content management and Battle Pass
8. QA, accessibility, privacy/security review and Play Store release
