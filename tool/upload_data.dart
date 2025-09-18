
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:myapp/firebase_options.dart';

// void main() async {
//   // Initialize Firebase
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//
//   final firestore = FirebaseFirestore.instance;
//   final moviesCollection = firestore.collection('movies');
//
//   print('Starting to upload movies...');
//
//   for (final movie in moviesCollection) {
//     try {
//       await moviesCollection.add({
//         'title': movie.title,
//         'description': movie.description,
//         'imageUrl': movie.imageUrl,
//         'movieLink': movie.movieLink, // Added movieLink
//         'categories': movie.categories,
//         'isFeatured': movie.isFeatured,
//       });
//       print('Uploaded: ${movie.title}');
//     } catch (e) {
//       print('Error uploading ${movie.title}: $e');
//     }
//   }
//
//   print('Finished uploading all movies.');
// }
