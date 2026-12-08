# Pulse Social

Pulse Social is a Flutter social media interface created for a laboratory activity. It provides a simple newsfeed, notification screen, and user profile with reusable widgets and responsive layout support.

## Features

- Newsfeed posts with text, images, dates, likes, and user avatars
- Notification list for posts, comments, reactions, and mentions
- User profile with customized name, follower count, and following count
- About, Posts, and Photos profile tabs
- Two-column Tokyo photo gallery
- Custom profile picture and profile cover image
- Reusable image widget with asset, network, and fallback support
- Responsive sizing with `flutter_screenutil`

## Getting Started

### Requirements

- Flutter SDK
- Dart SDK
- Android Studio, VS Code, or another supported editor
- An emulator or physical device

### Installation

```bash
flutter pub get
flutter run
```

### Test

```bash
flutter analyze
flutter test
```

## Project Structure

```text
lib/
  main.dart                 # Application entry point and routes
  constants.dart            # Shared colors and constants
  screens/
    home.screen.dart        # Main navigation screen
    post_card.dart          # Newsfeed screen
    notification_screen.dart
    profile_screen.dart
  widgets/
    custom_button.dart
    custom_info.dart
    custom_text.dart
    fallback_image.dart
    post_card.dart

assents/
  images/                   # Local post, profile, and Tokyo images
  icons/                    # Application icons
```

## Laboratory Discussion

In this activity, I integrated multiple screens using Flutter navigation and reusable widgets. I customized the profile name, follower count, and following count, and added About, Posts, and Photos tabs to the profile. The newsfeed card widget was reused across posts, while `GridView` was used to organize photos in a two-column layout.

One challenge was displaying images from both asset and network sources. Missing or incorrect image paths could leave empty areas in the interface. I resolved this by creating a reusable `FallbackImage` widget that supports local assets, network images, and fallback icons when an image cannot be displayed.

This activity improved my understanding of Flutter navigation, widget reuse, asset management, responsive layouts, and error handling. It also helped me build a more organized and user-friendly social media interface.

