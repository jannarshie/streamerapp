
// lib/data/movie_data.dart

class Movie {
  final String title;
  final String description;
  final String imageUrl;
  final String movieLink; // Added movieLink
  final List<String> categories;
  final bool isFeatured;

  Movie({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.movieLink, // Added movieLink
    required this.categories,
    this.isFeatured = false,
  });
}

final List<Movie> sampleMovies = [
  Movie(
    title: 'The Interstellar',
    description: "A team of explorers travel through a wormhole in space in an attempt to ensure humanity's survival.",
    imageUrl: 'https://picsum.photos/seed/m1/400/600',
    movieLink: 'https://storage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    categories: ['Sci-Fi', 'Drama'],
    isFeatured: true,
  ),
  Movie(
    title: 'The Joker',
    description: 'In Gotham City, a mentally troubled comedian is disregarded and mistreated by society.',
    imageUrl: 'https://picsum.photos/seed/m2/400/600',
    movieLink: 'https://storage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    categories: ['Drama', 'Thriller'],
  ),
  Movie(
    title: 'Avenger: Endgame',
    description: 'The Avengers assemble once more in order to reverse the actions of Thanos and restore balance to the universe.',
    imageUrl: 'https://picsum.photos/seed/m3/400/600',
    movieLink: 'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
    categories: ['Action', 'Sci-Fi'],
  ),
  Movie(
    title: 'Parasite',
    description: 'Greed and class discrimination threaten the newly formed symbiotic relationship between the wealthy Park family and the destitute Kim clan.',
    imageUrl: 'https://picsum.photos/seed/m4/400/600',
    movieLink: 'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
    categories: ['Thriller', 'Comedy', 'Drama'],
  ),
    Movie(
    title: 'Spirited Away',
    description: "During her family's move to the suburbs, a sullen 10-year-old girl wanders into a world ruled by gods, witches, and spirits.",
    imageUrl: 'https://picsum.photos/seed/m5/400/600',
    movieLink: 'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
    categories: ['Animation', 'Family'],
  ),
  Movie(
    title: 'The Grand Budapest Hotel',
    description: 'The adventures of Gustave H, a legendary concierge at a famous hotel from the fictional Republic of Zubrowka between the first and second World Wars.',
    imageUrl: 'https://picsum.photos/seed/m6/400/600',
    movieLink: 'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
    categories: ['Comedy', 'Drama'],
  ),
  Movie(
    title: 'Mad Max: Fury Road',
    description: 'In a post-apocalyptic wasteland, a woman rebels against a tyrannical ruler in search for her homeland with the help of a drifter named Max.',
    imageUrl: 'https://picsum.photos/seed/m7/400/600',
    movieLink: 'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4',
    categories: ['Action', 'Sci-Fi'],
  ),
];
