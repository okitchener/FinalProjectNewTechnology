class Movie {
  final int id;
  final String title;
  final String director;
  final double rating;
  final String genre;
  final String description;
  final String posterUrl;
  final int releaseYear;
  final List<String> cast;

  Movie({
    required this.id,
    required this.title,
    required this.director,
    required this.rating,
    required this.genre,
    required this.description,
    required this.posterUrl,
    required this.releaseYear,
    required this.cast,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Movie &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

// Mock movie database
final List<Movie> allMovies = [
  Movie(
    id: 1,
    title: 'Inception',
    director: 'Christopher Nolan',
    rating: 8.8,
    genre: 'Science Fiction',
    description:
        'A skilled thief who steals corporate secrets through dream-sharing technology is given the inverse task of planting an idea.',
    posterUrl: '🌀',
    releaseYear: 2010,
    cast: ['Leonardo DiCaprio', 'Marion Cotillard', 'Ellen Page'],
  ),
  Movie(
    id: 2,
    title: 'The Dark Knight',
    director: 'Christopher Nolan',
    rating: 9.0,
    genre: 'Action',
    description:
        'When the menace known as The Joker wreaks havoc on Gotham, Batman must accept one of the greatest tests.',
    posterUrl: '🦇',
    releaseYear: 2008,
    cast: ['Christian Bale', 'Heath Ledger', 'Aaron Eckhart'],
  ),
  Movie(
    id: 3,
    title: 'Pulp Fiction',
    director: 'Quentin Tarantino',
    rating: 8.9,
    genre: 'Crime Drama',
    description:
        'The lives of two mob hitmen, a boxer, a gangster and his wife intertwine in four tales of violence and redemption.',
    posterUrl: '🔫',
    releaseYear: 1994,
    cast: ['John Travolta', 'Samuel L. Jackson', 'Uma Thurman'],
  ),
  Movie(
    id: 4,
    title: 'Forrest Gump',
    director: 'Robert Zemeckis',
    rating: 8.8,
    genre: 'Drama',
    description:
        'The presidencies of Kennedy and Johnson unfold through the perspective of an Alabama man with an IQ of 75.',
    posterUrl: '👟',
    releaseYear: 1994,
    cast: ['Tom Hanks', 'Sally Field', 'Gary Sinise'],
  ),
  Movie(
    id: 5,
    title: 'Interstellar',
    director: 'Christopher Nolan',
    rating: 8.6,
    genre: 'Science Fiction',
    description:
        'A team of explorers travel through a wormhole in space in an attempt to ensure humanity\'s survival.',
    posterUrl: '🚀',
    releaseYear: 2014,
    cast: ['Matthew McConaughey', 'Anne Hathaway', 'Jessica Chastain'],
  ),
  Movie(
    id: 6,
    title: 'The Shawshank Redemption',
    director: 'Frank Darabont',
    rating: 9.3,
    genre: 'Drama',
    description:
        'Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.',
    posterUrl: '⛓️',
    releaseYear: 1994,
    cast: ['Tim Robbins', 'Morgan Freeman'],
  ),
  Movie(
    id: 7,
    title: 'The Matrix',
    director: 'The Wachowskis',
    rating: 8.7,
    genre: 'Science Fiction',
    description:
        'A computer programmer discovers that reality as he knows it is a simulation created by machines.',
    posterUrl: '💊',
    releaseYear: 1999,
    cast: ['Keanu Reeves', 'Laurence Fishburne', 'Carrie-Anne Moss'],
  ),
  Movie(
    id: 8,
    title: 'Gladiator',
    director: 'Ridley Scott',
    rating: 8.5,
    genre: 'Action',
    description:
        'A former Roman General sets out to exact vengeance against the corrupt emperor who murdered his family.',
    posterUrl: '⚔️',
    releaseYear: 2000,
    cast: ['Russell Crowe', 'Joaquin Phoenix', 'Lucilla'],
  ),
];
