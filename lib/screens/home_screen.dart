import 'package:material_ui/material_ui.dart';
import '../models/movie.dart';
import 'movie_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(Movie) onToggleFavorite;
  final List<Movie> favorites;

  const HomeScreen({
    super.key,
    required this.onToggleFavorite,
    required this.favorites,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Movie> filteredMovies;
  String selectedGenre = 'All';
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredMovies = allMovies;
    searchController.addListener(_filterMovies);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _filterMovies() {
    setState(() {
      filteredMovies = allMovies.where((movie) {
        final matchesSearch = movie.title
                .toLowerCase()
                .contains(searchController.text.toLowerCase()) ||
            movie.director
                .toLowerCase()
                .contains(searchController.text.toLowerCase());
        final matchesGenre =
            selectedGenre == 'All' || movie.genre == selectedGenre;
        return matchesSearch && matchesGenre;
      }).toList();
    });
  }

  List<String> get genres {
    final genreSet = {'All', ...allMovies.map((m) => m.genre).toSet()};
    return genreSet.toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search Bar
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: 'Search movies or directors...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.grey[100],
            ),
          ),
        ),
        // Genre Filter
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            itemCount: genres.length,
            itemBuilder: (context, index) {
              final genre = genres[index];
              final isSelected = selectedGenre == genre;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: FilterChip(
                  label: Text(genre),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      selectedGenre = genre;
                      _filterMovies();
                    });
                  },
                  backgroundColor: Colors.grey[200],
                  selectedColor: const Color(0xFF8B0000),
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              );
            },
          ),
        ),
        // Movie List
        Expanded(
          child: filteredMovies.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.movie_outlined,
                          size: 64, color: Colors.grey),
                      const SizedBox(height: 16),
                      Text(
                        'No movies found',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(8.0),
                  itemCount: filteredMovies.length,
                  itemBuilder: (context, index) {
                    final movie = filteredMovies[index];
                    final isFavorite = widget.favorites.contains(movie);
                    return MovieCard(
                      movie: movie,
                      isFavorite: isFavorite,
                      onFavoriteTap: () => widget.onToggleFavorite(movie),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MovieDetailScreen(
                              movie: movie,
                              isFavorite: isFavorite,
                              onToggleFavorite: () =>
                                  widget.onToggleFavorite(movie),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class MovieCard extends StatelessWidget {
  final Movie movie;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback onTap;

  const MovieCard({
    super.key,
    required this.movie,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      elevation: 2,
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 60,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              movie.posterUrl,
              style: const TextStyle(fontSize: 32),
            ),
          ),
        ),
        title: Text(
          movie.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(movie.director, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.star, size: 16, color: Colors.amber),
                const SizedBox(width: 4),
                Text(
                  '${movie.rating}/10',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 12),
                Chip(
                  label: Text(movie.genre),
                  labelStyle: const TextStyle(fontSize: 10),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : Colors.grey,
          ),
          onPressed: onFavoriteTap,
        ),
      ),
    );
  }
}
