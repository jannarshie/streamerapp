

import 'package:myapp/data/model/movie_data.dart';

class MovieRepository {
  static final List<Movie> _movies = [
    Movie(
      id: '1',
      title: 'Big Buck Bunny',
      overview: 'A large and lovable rabbit deals with three mischievous rodents.',
      posterPath: 'https://picsum.photos/seed/1/200/300',
      voteAverage: 8.5,
      videoUrl: 'http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    ),
    Movie(
      id: '2',
      title: 'Elephants Dream',
      overview: 'Two strange characters explore a surreal mechanical world.',
      posterPath: 'https://picsum.photos/seed/2/200/300',
      voteAverage: 7.8,
      videoUrl: 'http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    ),
    Movie(
      id: '3',
      title: 'For Bigger Blazes',
      overview: 'A lonely snowman contemplates his existence.',
      posterPath: 'https://picsum.photos/seed/3/200/300',
      voteAverage: 9.2,
      videoUrl: 'http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
    ),
    Movie(
      id: '4',
      title: 'For Bigger Fun',
      overview: 'A group of friends have fun in a giant world.',
      posterPath: 'https://picsum.photos/seed/4/200/300',
      voteAverage: 8.0,
      videoUrl: 'http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
    ),
    Movie(
      id: '5',
      title: 'For Bigger Joyrides',
      overview: 'A thrilling adventure with cars and explosions.',
      posterPath: 'https://picsum.photos/seed/5/200/300',
      voteAverage: 9.5,
      videoUrl: 'http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
    ),
    Movie(
      id: '6',
      title: 'For Bigger Meltdowns',
      overview: 'A dramatic story of love and loss.',
      posterPath: 'https://picsum.photos/seed/6/200/300',
      voteAverage: 8.7,
      videoUrl: 'http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4',
    ),
  ];

  Future<List<Movie>> getTrendingMovies() async {
    // Simulate a network delay.
    await Future.delayed(const Duration(seconds: 1));
    return _movies;
  }

  Future<Movie> getMovieById(String id) async {
    // Simulate a network delay.
    await Future.delayed(const Duration(seconds: 1));
    return _movies.firstWhere((movie) => movie.id == id, orElse: () => _movies.first);
  }
}
