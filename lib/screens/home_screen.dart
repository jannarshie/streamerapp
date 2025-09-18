
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myapp/data/model/movie_data.dart';
import 'package:myapp/widgets/featured_movie_card.dart';
import 'package:myapp/widgets/movie_carousel.dart';

import '../presentation/providers/movie_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trendingMovies = ref.watch(trendingMoviesProvider);
    // Placeholder data for carousels
    final List<String> trendingImageUrls = [
      'https://picsum.photos/seed/m1/200/300',
      'https://picsum.photos/seed/m2/200/300',
      'https://picsum.photos/seed/m3/200/300',
      'https://picsum.photos/seed/m4/200/300',
      'https://picsum.photos/seed/m5/200/300',
    ];

    final List<String> newReleasesImageUrls = [
      'https://picsum.photos/seed/n1/200/300',
      'https://picsum.photos/seed/n2/200/300',
      'https://picsum.photos/seed/n3/200/300',
      'https://picsum.photos/seed/n4/200/300',
      'https://picsum.photos/seed/n5/200/300',
    ];


    return Scaffold(
      appBar: AppBar(
        title: const Text('Cineverse'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Handle search action
            },
          ),
        ],
      ),
      body: trendingMovies.when(
        data: (movies) => _buildListView(context, movies),
        error: (error, stackTrace) => Center(child: Text('Error: $error')),
        loading: () => const Center(child: CircularProgressIndicator()),
      )
    );
  }

  Widget _buildListView(BuildContext context, List<Movie> movies) {
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: FeaturedMovieCard(
            movie: Random().nextBool() ? movies[0] : movies[movies.length - 1],
          ),
        ),
        const SizedBox(height: 24),
        MovieCarousel(
          title: 'Trending Now',
          movies: movies,
        ),
        const SizedBox(height: 24),
        MovieCarousel(
          title: 'New Releases',
          movies: movies,
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
