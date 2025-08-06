# Sports Connect App

A modern Flutter application that connects players with amateur and semi-professional teams for real-life matches.

## Features

### ✅ Implemented Features

1. **Authentication System**
   - Sign up as Player or Team
   - Sign in functionality
   - User profile management

2. **Modern UI Design**
   - Beautiful home screen with animated gradient background
   - Sports image carousel with auto-play
   - Custom bottom navigation bar
   - Smooth animations throughout

3. **Player Features**
   - Set price per game
   - Specify sport and position
   - View match history
   - Track earnings and ratings

4. **Team Features**
   - Team management interface
   - Specify team level (amateur/semi-professional)
   - Player search functionality

5. **Core Screens**
   - Home: Carousel with quick actions
   - Search: Find players or teams
   - Matches: View upcoming, in-progress, and completed matches
   - Profile: User settings and statistics

## Running the App

### Option 1: With Mock Data (Recommended for Demo)
```bash
flutter run lib/main_no_firebase.dart
```

### Option 2: With Firebase (Requires Setup)
1. Create a Firebase project
2. Add Firebase configuration files
3. Run:
```bash
flutter run
```

## Project Structure

```
lib/
├── models/
│   └── user_model.dart
├── screens/
│   ├── auth/
│   │   ├── sign_in_screen.dart
│   │   └── sign_up_screen.dart
│   ├── home_screen.dart
│   ├── search_screen.dart
│   ├── matches_screen.dart
│   ├── profile_screen.dart
│   └── main_navigation_screen.dart
├── services/
│   ├── auth_service.dart
│   └── mock_auth_service.dart
├── main.dart
└── main_no_firebase.dart
```

## Technologies Used

- Flutter & Dart
- Firebase (Auth & Firestore) - optional
- Provider for state management
- Carousel Slider for image carousel
- Cached Network Image for efficient image loading
- Animations package for smooth transitions

## Design Highlights

- **Color Scheme**: Green primary color representing sports fields
- **Animated Background**: Gradient animation on home screen
- **Responsive Design**: Adapts to different screen sizes
- **Material Design**: Following Material Design principles

## Future Enhancements

- Real-time match booking system
- In-app payment integration
- Player rating and review system
- Team formation features
- Chat functionality
- Match statistics tracking
- Push notifications for match updates

## Screenshots

The app features:
- Modern sign-in/up screens with gradient backgrounds
- Interactive home screen with sports carousel
- Intuitive bottom navigation
- Clean profile management interface

## Notes

- The mock version (main_no_firebase.dart) allows you to explore the app without Firebase setup
- All images are loaded from Unsplash for demonstration purposes
- The app is designed to be easily extensible with additional features