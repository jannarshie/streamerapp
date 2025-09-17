
import 'package:flutter/material.dart';
import 'package:myapp/widgets/featured_movie_card.dart';
import 'package:myapp/widgets/movie_carousel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: FeaturedMovieCard(),
          ),
          const SizedBox(height: 24),
          MovieCarousel(
            title: 'Trending Now',
            imageUrls: trendingImageUrls,
          ),
          const SizedBox(height: 24),
          MovieCarousel(
            title: 'New Releases',
            imageUrls: newReleasesImageUrls,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
