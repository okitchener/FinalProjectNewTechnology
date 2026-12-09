# 🏗️ Flutter Movie Rating App - Architecture & Structure

## Application Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    MovieRatingApp (Root)                    │
│                   (Stateful Widget)                         │
└──────────────────────────┬──────────────────────────────────┘
                           │
                    ┌──────▼─────────┐
                    │  Scaffold      │
                    │  - AppBar      │
                    │  - Body        │
                    │  - BottomNav   │
                    └──────┬─────────┘
                           │
        ┌──────────────────┴───────────────────┐
        │                                       │
    ┌───▼────┐                           ┌────▼────┐
    │ Index 0│                           │ Index 1 │
    └───┬────┘                           └────┬────┘
        │                                     │
   ┌────▼─────────┐                   ┌──────▼─────────┐
   │ HomeScreen   │                   │FavoritesScreen │
   │  - Search    │                   │  - FavList     │
   │  - Filter    │                   │  - Empty State │
   │  - MovieList │                   │  - Navigation  │
   └────┬─────────┘                   └────────────────┘
        │
   ┌────▼─────────────────┐
   │ MovieDetailScreen    │
   │  - Details           │
   │  - Rating Widget     │
   │  - Review Form       │
   │  - Favorite Toggle   │
   └──────────────────────┘
```

## Component Hierarchy

```
MovieRatingApp (StatefulWidget)
│
├── State: _MovieRatingAppState
│   ├── favoriteMovies: List<Movie>
│   ├── _selectedIndex: int
│   │
│   └── toggleFavorite(Movie): void
│       └── setState()
│
├── MaterialApp
│   ├── theme: ThemeData
│   │   └── primarySwatch: Colors.red
│   │   └── appBarTheme: AppBarTheme
│   │
│   └── home: Scaffold
│       ├── AppBar: "🎬 Movie Ratings"
│       │   └── centerTitle: true
│       │
│       ├── body: _screens[_selectedIndex]
│       │   ├── [0] HomeScreen
│       │   │   ├── TextField (Search)
│       │   │   ├── ListView (FilterChips)
│       │   │   └── ListView (MovieCards)
│       │   │       ├── MovieCard
│       │   │       │   ├── Container (Poster)
│       │   │       │   ├── ListTile
│       │   │       │   │   ├── Text (Title)
│       │   │       │   │   ├── Text (Director)
│       │   │       │   │   ├── Row (Rating, Genre)
│       │   │       │   │   └── IconButton (Favorite)
│       │   │       │   └── onTap -> MovieDetailScreen
│       │   │
│       │   └── [1] FavoritesScreen
│       │       ├── EmptyState (if no favorites)
│       │       └── ListView (FavMovie Cards)
│       │           └── onTap -> MovieDetailScreen
│       │
│       └── bottomNavigationBar: BottomNavigationBar
│           ├── BottomNavigationBarItem (Discover)
│           └── BottomNavigationBarItem (Favorites)
```

## Data Model

```
Movie Class
├── id: int
├── title: String
├── director: String
├── rating: double
├── genre: String
├── description: String
├── posterUrl: String
├── releaseYear: int
└── cast: List<String>

Methods:
├── operator ==(Object): bool
└── get hashCode(): int

Singleton:
└── allMovies: List<Movie> (8 movies)
```

## Screen Flow Diagram

```
┌─────────────────┐
│   App Launch    │
└────────┬────────┘
         │
         ▼
┌──────────────────────────────────────┐
│      HomeScreen (Discover Tab)       │
│  - Browse all 8 movies               │
│  - Search bar visible                │
│  - Genre filters available           │
│  - Movie cards with favorites toggle │
└──────────┬──────────────┬────────────┘
           │              │
      Tap Movie       Tap Favorite
           │              │
           ▼              │
┌─────────────────────┐   │
│MovieDetailScreen    │   │
│- Full details       │   │
│- 5-star rating      │   │
│- Review submission  │   │
│- Favorite toggle    │   │
└──────────┬──────────┘   │
           │              │
      Back Button    State Update
           │              │
           └──────┬───────┘
                  │
                  ▼
        ┌──────────────────────────────────────┐
        │   FavoritesScreen (Favorites Tab)    │
        │ - Shows saved movies                 │
        │ - Empty state if none                │
        │ - Remove from favorites              │
        │ - Navigation to details              │
        └──────────────────────────────────────┘
```

## State Management Flow

```
User Interaction
       │
       ▼
┌─────────────────────────┐
│  Event (tap favorite)   │
└────────────┬────────────┘
             │
             ▼
┌──────────────────────────────┐
│ toggleFavorite(movie)        │
│ - Check if in list           │
│ - Add or remove              │
└────────────┬─────────────────┘
             │
             ▼
┌────────────────────────────┐
│ setState()                 │
│ - Triggers rebuild         │
│ - Updates UI               │
│ - Preserves scroll state   │
└────────────┬───────────────┘
             │
             ▼
┌─────────────────────────────────┐
│ Build New Widget Tree           │
│ - HomeScreen updates            │
│ - FavoritesScreen updates       │
│ - favoriteMovies state reflects │
└─────────────────────────────────┘
```

## Search & Filter Logic

```
User Input
   │
   ├─► Search Text (onChange)
   │       │
   │       └─► _filterMovies()
   │           │
   │           ├─► Check title contains search
   │           ├─► Check director contains search
   │           └─► Apply genre filter
   │
   └─► Genre Selection (onSelected)
       │
       └─► _filterMovies()
           │
           └─► Apply both search and genre

Result:
filteredMovies: List<Movie> (dynamic)
     │
     └─► ListView rebuilds with new list
```

## Navigation Stack

```
Initial: [HomeScreen]

Tap Movie Card:
  [HomeScreen] → push → [MovieDetailScreen]
  Stack: [HomeScreen, MovieDetailScreen]

Tap Back:
  [MovieDetailScreen] → pop
  Stack: [HomeScreen]

Switch to Favorites Tab:
  Set _selectedIndex = 1
  Body rebuilds to show FavoritesScreen
  Stack: [HomeScreen] (preserved)

Tap Movie in Favorites:
  [FavoritesScreen] → push → [MovieDetailScreen]
  Stack: [HomeScreen, MovieDetailScreen]

Tap Back:
  [MovieDetailScreen] → pop
  Stack: [HomeScreen]
  _selectedIndex still = 1 (shows FavoritesScreen)
```

## Widget Dependency Tree

```
MaterialApp
├── ColorScheme (Material 3)
├── ThemeData
│   ├── primarySwatch: Colors.red
│   ├── useMaterial3: true
│   └── AppBarTheme
│       ├── backgroundColor: #8B0000
│       ├── foregroundColor: white
│       └── elevation: 0
│
└── Scaffold
    ├── AppBar
    │   ├── Title: Text
    │   └── ElevatedButton (implicit)
    │
    ├── Body: [HomeScreen | FavoritesScreen]
    │   │
    │   ├── HomeScreen
    │   │   ├── TextField (search)
    │   │   │   ├── decoration: InputDecoration
    │   │   │   └── onChanged: _filterMovies
    │   │   │
    │   │   ├── SizedBox (height: 50)
    │   │   │   └── ListView
    │   │   │       └── FilterChip (foreach genre)
    │   │   │
    │   │   └── Expanded
    │   │       └── ListView
    │   │           └── MovieCard (foreach movie)
    │   │               ├── Container (poster)
    │   │               ├── ListTile
    │   │               └── IconButton (favorite)
    │   │
    │   └── FavoritesScreen
    │       ├── Center (empty state)
    │       └── ListView
    │           └── Card (foreach favorite)
    │
    └── BottomNavigationBar
        ├── BottomNavigationBarItem (Discover)
        └── BottomNavigationBarItem (Favorites)
```

## File Organization

```
movie_rating_app/
│
├── lib/
│   ├── main.dart                    ← Entry point, app structure
│   │
│   ├── models/
│   │   └── movie.dart               ← Data model + mock data
│   │
│   └── screens/
│       ├── home_screen.dart         ← Discovery & search
│       ├── movie_detail_screen.dart ← Details & rating
│       └── favorites_screen.dart    ← Favorites management
│
├── test/
│   └── widget_test.dart             ← Test suite
│
└── Documentation/
    ├── README.md                     ← Project overview
    ├── QUICKSTART.md                ← Getting started
    ├── FEATURES.md                  ← Feature details
    ├── REQUIREMENTS_VERIFICATION.md ← Requirements checklist
    └── ARCHITECTURE.md              ← This file
```

## Key Design Patterns

### 1. **Callback Pattern**
```dart
// Parent passes callback to child
onToggleFavorite: (Movie movie) => toggleFavorite(movie)

// Child invokes callback
onPressed: () => onToggleFavorite(movie)
```

### 2. **Builder Pattern**
```dart
// ItemBuilder for dynamic list construction
itemBuilder: (context, index) {
  final movie = filteredMovies[index];
  return MovieCard(...);
}
```

### 3. **Container Pattern**
```dart
// Container for consistent styling
Container(
  padding: ...,
  decoration: BoxDecoration(...),
  child: Text(...)
)
```

### 4. **State Lifting**
```dart
// State lives at root (MovieRatingApp)
// Passed down to children via constructor
class HomeScreen extends StatefulWidget {
  final List<Movie> favorites;
  final Function onToggleFavorite;
}
```

## Performance Optimizations

1. **ListView instead of SingleChildScrollView** - Virtual scrolling
2. **const constructors** - Prevents rebuilds
3. **setState scoping** - Only rebuilds affected widgets
4. **Efficient filtering** - Using .where() with single pass
5. **Copy-on-write** - Lists create new instances when modified

---

## Summary

The Movie Rating App demonstrates:
- ✅ Proper widget hierarchy
- ✅ State management best practices
- ✅ Navigation patterns
- ✅ Data modeling
- ✅ Responsive design
- ✅ Separation of concerns
- ✅ Reusable components
- ✅ Flutter best practices

**Total Components**: 50+ Flutter widgets  
**Code Organization**: Modular, scalable structure  
**Architecture**: MVVM-inspired with proper separation
