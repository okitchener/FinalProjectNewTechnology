# 🚀 Quick Start Guide - Movie Rating App

## What is this app?

A fully functional Flutter application that demonstrates how to build a professional cross-platform mobile app. The app lets you discover movies, search them, rate them, and save your favorites!

## ⚡ Running the App

### Step 1: Ensure Flutter is installed
```bash
flutter --version
```

### Step 2: Navigate to project
```bash
cd C:\Users\Okitc\flutter_projects\movie_rating_app
```

### Step 3: Get dependencies
```bash
flutter pub get
```

### Step 4: Run the app
```bash
flutter run
```

Choose your target device when prompted:
- `1` for Android emulator
- `2` for iOS simulator
- `chrome` for web browser
- `windows` for Windows desktop

## 🎬 How to Use the App

### Discover Movies
1. Open the app → You're on the **Discover** tab
2. See all available movies in a beautiful list
3. Each movie card shows:
   - Movie emoji poster
   - Title and director
   - Rating (out of 10)
   - Genre badge
   - Heart icon (click to favorite)

### Search & Filter
1. **Search Box**: Type a movie title or director name
2. **Genre Chips**: Click to filter by genre:
   - All (show everything)
   - Action
   - Drama
   - Science Fiction
   - Crime Drama

### View Movie Details
1. Tap any movie card to see full details
2. See the complete synopsis
3. View all cast members
4. Read the official rating

### Rate & Review
1. On the detail screen, scroll down
2. Click the stars (1-5) to rate the movie
3. Write your review in the text box
4. Click "Submit Review" to save it

### Save Favorites
1. Click the heart ❤️ icon (on card or detail screen)
2. Go to the **Favorites** tab
3. See all your saved movies
4. Click the heart again to remove from favorites

## 🎨 App Features

✅ **8 real movies** with full data  
✅ **Search functionality** - find movies by name or director  
✅ **Genre filtering** - filter by movie type  
✅ **Movie details** - synopsis, cast, director, year  
✅ **5-star rating system** - rate movies yourself  
✅ **Review submission** - write and submit reviews  
✅ **Favorites management** - save and manage favorites  
✅ **Beautiful UI** - Material Design 3  
✅ **Multiple screens** - smooth navigation  
✅ **Cross-platform** - runs on Android, iOS, Web, Windows, macOS, Linux

## 📊 Tech Stack

| Component | Technology |
|-----------|-----------|
| Framework | Flutter 3.50.0 |
| Language | Dart 3.14.0 |
| UI Design | Material Design 3 |
| Data | Mock database (8 movies) |
| Testing | Flutter widget tests |

## 🧪 Run Tests

```bash
flutter test
```

Expected output:
```
✓ Movie Rating App loads successfully
✓ Navigation between tabs works
✓ All tests passed!
```

## 📂 Project Structure

```
lib/
├── main.dart                  → App entry point
├── models/movie.dart          → Movie data model
├── screens/
│   ├── home_screen.dart       → Movie discovery
│   ├── movie_detail_screen.dart → Movie details
│   └── favorites_screen.dart  → Favorites
```

## 🎯 Key Flutter Concepts Demonstrated

1. **State Management** - Using StatefulWidget with setState
2. **Navigation** - Using MaterialPageRoute and Navigator
3. **Layouts** - Row, Column, ListView, Expanded
4. **Forms** - TextField for search and reviews
5. **UI Components** - Cards, Chips, IconButton, ElevatedButton
6. **Styling** - Theme, AppBarTheme, Material Design 3
7. **Collections** - List filtering and mapping
8. **Event Handling** - Callbacks and onTap listeners

## 💡 Tips

- **Hot Reload**: Press `r` in terminal to refresh app while running
- **Hot Restart**: Press `R` for full restart
- **Debug Info**: Press `d` to show debug info
- **Quit**: Press `q` to exit

## 🌐 Build for Different Platforms

```bash
# Android APK
flutter build apk

# iOS App
flutter build ios

# Web
flutter build web

# Windows Desktop
flutter build windows
```

## 🐛 Troubleshooting

**Issue: "Flutter not found"**
- Add Flutter to your PATH
- Or use full path: `C:\path\to\flutter\bin\flutter run`

**Issue: "No devices found"**
- Start Android emulator: `emulator -avd <name>`
- Or connect physical device via USB

**Issue: "Dependency error"**
```bash
flutter pub get
flutter pub upgrade
```

## 🎓 What You'll Learn

This app is a great learning resource for:
- Building multi-screen Flutter apps
- Implementing search and filter functionality
- Creating interactive UI components
- Managing app state effectively
- Following clean code architecture
- Writing testable Flutter code
- Using Material Design 3

## 📱 Next Steps

Try customizing:
1. **Add more movies** - Edit `lib/models/movie.dart`
2. **Change colors** - Modify theme in `lib/main.dart`
3. **Add persistence** - Integrate SharedPreferences for favorites
4. **Connect to API** - Replace mock data with real API
5. **Add authentication** - Implement user login

---

**Happy coding! 🎬✨**
