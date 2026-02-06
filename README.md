# Spotnik - Spotify Clone

A Flutter music streaming application inspired by Spotify.

## Features

- **Home Screen**: Recommended playlists and songs.
- **Search**: Browse categories.
- **Library**: Saved songs and playlists.
- **Player**: Full-screen player with controls, progress bar, album art.
- **Mini Player**: Persistent player at the bottom.
- **Dark Theme**: Modern Spotify-like UI (#121212).

## Tech Stack

- **Flutter**: UI Framework.
- **Riverpod**: State Management.
- **Just Audio**: Audio Streaming.
- **Google Fonts**: Typography.

## How to Run

1.  **Install Flutter**: Ensure Flutter SDK is installed and configured.
2.  **Get Dependencies**: `flutter pub get`
3.  **Run**: `flutter run`

## Folder Structure

- `lib/models`: Data models (Song, Playlist, Category).
- `lib/providers`: Riverpod providers and Audio controller.
- `lib/screens`: UI Screens (Home, Search, Library, Player).
- `lib/widgets`: Reusable widgets (Cards, Tiles, MiniPlayer).
- `lib/services`: API services (Mocked in providers for this demo).
