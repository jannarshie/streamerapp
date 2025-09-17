
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myapp/features/movies/data/models/movie_model.dart';
import 'package:myapp/features/movies/data/repositories/movie_repository.dart';

// Provides an instance of MovieRepository
final movieRepositoryProvider = Provider<MovieRepository>((ref) {
  return MovieRepository();
});

// Provides the list of trending movies
final trendingMoviesProvider = FutureProvider<List<Movie>>((ref) {
  final movieRepository = ref.watch(movieRepositoryProvider);
  return movieRepository.getTrendingMovies();
});

// Provides a single movie by its ID
final movieByIdProvider = FutureProvider.family<Movie, String>((ref, movieId) {
  final movieRepository = ref.watch(movieRepositoryProvider);
  return movieRepository.getMovieById(movieId);
});
