import 'package:material_ui/material_ui.dart';
import 'models/movie.dart';
import 'screens/home_screen.dart';
import 'screens/favorites_screen.dart';

void main() {
  runApp(const MovieRatingApp());
}

class MovieRatingApp extends StatefulWidget {
  const MovieRatingApp({super.key});

  @override
  State<MovieRatingApp> createState() => _MovieRatingAppState();
}

class _MovieRatingAppState extends State<MovieRatingApp> {
  final List<Movie> favoriteMovies = [];
  int _selectedIndex = 0;

  void toggleFavorite(Movie movie) {
    setState(() {
      if (favoriteMovies.contains(movie)) {
        favoriteMovies.remove(movie);
      } else {
        favoriteMovies.add(movie);
      }
    });
  }

  late final List<Widget> _screens = [
    HomeScreen(
      onToggleFavorite: toggleFavorite,
      favorites: favoriteMovies,
    ),
    FavoritesScreen(
      favorites: favoriteMovies,
      onToggleFavorite: toggleFavorite,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Rating App',
      theme: ThemeData(
        primarySwatch: Colors.red,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF8B0000),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('🎬 Movie Ratings'),
          centerTitle: true,
          elevation: 2,
        ),
        body: _screens[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Discover',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Favorites',
            ),
          ],
        ),
      ),
    );
  }
}
