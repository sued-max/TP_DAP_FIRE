import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/game_model.dart';

class GameRepository {
  final FirebaseFirestore _firestore;

  GameRepository(this._firestore);

  CollectionReference get _gamesRef => _firestore.collection('games');

  Stream<List<Game>> watchGames() {
    return _gamesRef.orderBy('title').snapshots().map(
          (snapshot) =>
              snapshot.docs.map((doc) => Game.fromFirestore(doc)).toList(),
        );
  }

  Stream<Game?> watchGameById(String id) {
    return _gamesRef.doc(id).snapshots().map((doc) {
      if (!doc.exists) return null;
      return Game.fromFirestore(doc);
    });
  }

  Future<void> addGame(Game game) async {
    await _gamesRef.add(game.toMap());
  }

  Future<void> updateGame(Game game) async {
    await _gamesRef.doc(game.id).update(game.toMap());
  }

  Future<void> deleteGame(String id) async {
    await _gamesRef.doc(id).delete();
  }
}