# 🎬 Movie Rating App - Flutter Cross-Platform Application

A professional, feature-rich Flutter application demonstrating modern mobile app development. The Movie Rating App allows users to discover, search, rate, and manage their favorite movies with a beautiful, responsive UI.

## ✨ Features

### 1. **Movie Discovery** (Home Screen)
   - Browse 8+ curated movies from various genres
   - Search functionality for movies and directors
   - Genre-based filtering (Action, Drama, Sci-Fi, Crime Drama)
   - Movie cards displaying essential info at a glance:
     - Movie poster emoji
     - Title and director
     - IMDb-style rating
     - Genre chip
     - Quick favorite toggle

### 2. **Detailed Movie Information** (Movie Detail Screen)
   - Full movie synopsis
   - Director and release year
   - Complete cast list (displayed as chips)
   - Professional rating badge
   - Favorite bookmark functionality

### 3. **Interactive Ratings System**
   - 5-star interactive rating widget
   - Real-time rating display
   - User can rate movies on a personal scale

### 4. **Review Submission**
   - Multi-line text field for writing reviews
   - Validation (can only submit with a rating)
   - Success feedback via SnackBar
   - Professional UI with Material Design 3

### 5. **Favorites Management** (Favorites Screen)
   - Persistent list of favorite movies
   - Quick access to favorite movies
   - Remove from favorites functionality
   - Empty state with helpful message
   - Easy navigation to movie details

### 6. **Navigation**
   - Bottom navigation bar with 2 main screens
   - Smooth screen transitions
   - Full navigation history (can go back from detail screens)

## 🛠️ Technology Stack

- **Framework**: Flutter 3.50.0
- **Language**: Dart 3.14.0
- **UI Kit**: Material Design 3 (Material UI)
- **Architecture**: Stateful Widgets with State Management
- **Data**: Mock data with 8 curated movies
- **Testing**: Flutter widget tests

## 📱 Project Structure

```
lib/
├── main.dart                          # App entry point & navigation logic
├── models/
│   └── movie.dart                     # Movie model & mock data
├── screens/
│   ├── home_screen.dart               # Movie discovery & search
│   ├── movie_detail_screen.dart       # Movie details & rating
│   └── favorites_screen.dart          # Favorites management
└── widgets/                           # Reusable components
```

## 🎨 UI/UX Highlights

- **Professional Color Scheme**: Dark red accent (#8B0000) with Material Design 3
- **Responsive Layout**: Adapts to all screen sizes
- **Material Design 3**: Modern, clean aesthetic
- **Intuitive Navigation**: Clear bottom navigation with icons and labels
- **Visual Hierarchy**: Proper spacing, typography, and color contrast
- **Interactive Elements**: Buttons, chips, cards with proper feedback
- **Empty States**: User-friendly empty favorites screen
- **Search & Filter**: Real-time search with genre filtering

## 🚀 Getting Started

### Prerequisites
- Flutter 3.50.0 or later
- Dart 3.14.0 or later
- Android SDK or iOS SDK (depending on target platform)

### Installation

1. Navigate to the project directory:
   ```bash
   cd C:\Users\Okitc\flutter_projects\movie_rating_app
   ```

2. Get dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

### Running on Specific Device

```bash
# Android
flutter run -d <device-id>

# iOS
flutter run -d <device-id>

# Web
flutter run -d chrome

# Windows
flutter run -d windows
```

## 🧪 Testing

Run the test suite:
```bash
flutter test
```

The test suite includes:
- App initialization test
- Navigation functionality test
- UI element presence verification

## 📋 App Walkthrough

### Home Screen (Discover)
1. **Search Bar**: Type a movie title or director name to filter
2. **Genre Chips**: Tap to filter by specific genres
3. **Movie Cards**: Tap to view details, heart icon to add/remove favorites
4. **Dynamic List**: Updates in real-time as you search/filter

### Movie Detail Screen
1. **Movie Poster & Title**: Large, prominent display
2. **Rating Badge**: Shows the IMDb rating in an attractive container
3. **Info Section**: Director, genre, and release year
4. **Synopsis**: Full movie description
5. **Cast Section**: All actors displayed as interactive chips
6. **Rating Section**: Interactive 5-star rating system
7. **Review Section**: Text area for writing reviews
8. **Submit Button**: Enables after selecting a rating

### Favorites Screen
1. **Empty State**: Helpful message when no favorites added
2. **Favorites List**: All bookmarked movies displayed
3. **Quick Actions**: Tap to view details or remove (heart icon)

## 🎯 Demonstrating Flutter Capabilities

This app showcases:

### ✅ Dart Language Features
- Object-oriented programming with classes
- State management with StatefulWidget and StatelessWidget
- List operations and filtering with `.where()` and `.map()`
- Equality operators for custom objects
- Collections (List, Set)

### ✅ Flutter Framework Features
- Material Design 3 components
- Navigation and routing (MaterialPageRoute, Navigator)
- Responsive layouts (Row, Column, Expanded, ListView)
- Form inputs (TextField, TextFormField)
- Interactive widgets (GestureDetector, ElevatedButton)
- State updates (setState)
- Theme customization (ThemeData, AppBarTheme)
- Widget composition and reusability

### ✅ Advanced UI Patterns
- Bottom navigation bar with state management
- Search and filter in real-time
- Modal navigation to detail screens
- Scroll behavior with ListView
- Icon usage from Material Design
- Color schemes and gradients
- Proper spacing and padding
- Empty state UI

### ✅ Application Architecture
- Clear separation of concerns (models, screens)
- Reusable components (MovieCard, MovieInfoRow)
- Prop drilling for state management
- Event callbacks (onToggleFavorite)
- Widget composition patterns

## 🔧 Customization

### Add More Movies
Edit `lib/models/movie.dart` and add to the `allMovies` list:

```dart
Movie(
  id: 9,
  title: 'Your Movie',
  director: 'Director Name',
  rating: 8.5,
  genre: 'Genre',
  description: 'Movie description...',
  posterUrl: '🎥',
  releaseYear: 2024,
  cast: ['Actor 1', 'Actor 2'],
),
```

### Change Color Scheme
Modify the theme in `lib/main.dart`:

```dart
appBarTheme: const AppBarTheme(
  backgroundColor: Color(0xFF8B0000), // Change this hex color
  foregroundColor: Colors.white,
),
```

## 📊 Movie Data Sample

The app includes 8 movies:
- Inception (Christopher Nolan)
- The Dark Knight (Christopher Nolan)
- Pulp Fiction (Quentin Tarantino)
- Forrest Gump (Robert Zemeckis)
- Interstellar (Christopher Nolan)
- The Shawshank Redemption (Frank Darabont)
- The Matrix (The Wachowskis)
- Gladiator (Ridley Scott)

## 🌍 Cross-Platform Support

The app runs on:
- ✅ Android
- ✅ iOS
- ✅ Windows
- ✅ macOS
- ✅ Linux
- ✅ Web

## 📝 Notes

- This app uses mock data; no backend API required
- Favorites are stored in memory (session-based)
- All features are fully functional for demonstration
- Tests verify core functionality

## 🎓 Learning Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Material Design 3](https://m3.material.io/)
- [Flutter Best Practices](https://flutter.dev/docs/testing/best-practices)

## 📄 License

This project is provided as-is for educational and demonstration purposes.

---

**Created**: December 2026  
**Framework**: Flutter 3.50.0  
**Language**: Dart 3.14.0  
**Status**: Complete & Fully Functional ✅
