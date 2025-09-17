
import 'package:flutter/material.dart';
import 'package:myapp/widgets/category_card.dart';

class BrowseScreen extends StatelessWidget {
  const BrowseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder data for categories
    final Map<String, String> categories = {
      'Action': 'https://picsum.photos/seed/c1/300/200',
      'Comedy': 'https://picsum.photos/seed/c2/300/200',
      'Drama': 'https://picsum.photos/seed/c3/300/200',
      'Sci-Fi': 'https://picsum.photos/seed/c4/300/200',
      'Horror': 'https://picsum.photos/seed/c5/300/200',
      'Romance': 'https://picsum.photos/seed/c6/300/200',
      'Documentary': 'https://picsum.photos/seed/c7/300/200',
      'Animation': 'https://picsum.photos/seed/c8/300/200',
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Browse'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          childAspectRatio: 1.5, // Adjust for a more rectangular shape
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final categoryName = categories.keys.elementAt(index);
          final imageUrl = categories.values.elementAt(index);
          return CategoryCard(
            categoryName: categoryName,
            imageUrl: imageUrl,
          );
        },
      ),
    );
  }
}
