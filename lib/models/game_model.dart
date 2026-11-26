import 'package:cloud_firestore/cloud_firestore.dart';

class Game {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String genre;
  final String platform;
  final int releaseYear;
  final String userId;

  Game({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.genre,
    required this.platform,
    required this.releaseYear,
    required this.userId,
  });

  factory Game.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Game(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      genre: data['genre'] ?? '',
      platform: data['platform'] ?? '',
      releaseYear: data['releaseYear'] ?? 2000,
      userId: data['userId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'genre': genre,
      'platform': platform,
      'releaseYear': releaseYear,
      'userId': userId,
    };
  }
}