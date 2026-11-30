# DSP Movies — Flutter Android MVP

Starter source includes email/password auth, catalog categories, details, video playback from authorized URLs, favorites, and admin-only content entry.

## Requirements
Flutter stable SDK, Android Studio + Android SDK, and a Supabase project.

## 1. Create project
Unzip the archive. In a terminal:
```bash
flutter doctor
flutter create dsp_movies
```
Copy this archive's `lib/`, `pubspec.yaml`, and `supabase/` into the newly created project, replacing matching files. Then:
```bash
cd dsp_movies
flutter pub get
```

## 2. Configure Supabase
1. Create a free project at https://supabase.com/dashboard.
2. Open SQL Editor and run `supabase/schema.sql`.
3. In Project Settings > API Keys, copy Project URL and publishable key.
4. Create an account in the app, then assign admin to your own email from SQL Editor:
```sql
update public.profiles set role='admin' where email='YOUR_EMAIL@example.com';
```
Never put the `service_role` or secret key in the Android app.

## 3. Android internet permission
In `android/app/src/main/AndroidManifest.xml`, add inside `<manifest>` and outside `<application>`:
```xml
<uses-permission android:name="android.permission.INTERNET" />
```

## 4. Run
```bash
flutter run --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co --dart-define=SUPABASE_PUBLISHABLE_KEY=YOUR_PUBLISHABLE_KEY
```

## 5. Add licensed content
Sign in with the admin account. Open Admin and enter title, category, description, poster URL and a video URL that you own or are licensed to stream. Test on a real Android device; the URL must be reachable and use a supported format such as MP4 or HLS.

## 6. Build APK
```bash
flutter build apk --release --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co --dart-define=SUPABASE_PUBLISHABLE_KEY=YOUR_PUBLISHABLE_KEY
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

For split APKs:
```bash
flutter build apk --split-per-abi --release --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co --dart-define=SUPABASE_PUBLISHABLE_KEY=YOUR_PUBLISHABLE_KEY
```

## Scope / limitations
This is a starter MVP, not a verified production release. Offline file downloads, subtitles, DRM, signed media URLs, TMDB integration and direct file upload are not implemented yet. For production, use a private Storage bucket, short-lived signed URLs and server-side authorization. Only use media whose license allows streaming and offline copies. TMDB metadata/artwork does not grant streaming rights. Review RLS and Data API exposure settings before launch.
