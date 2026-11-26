import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_model.dart';
import '../repositories/game_repository.dart';

final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final gameRepositoryProvider = Provider<GameRepository>((ref) {
  return GameRepository(ref.watch(firestoreProvider));
});

final gamesStreamProvider = StreamProvider<List<Game>>((ref) {
  return ref.watch(gameRepositoryProvider).watchGames();
});

final gameDetailProvider =
    StreamProvider.family<Game?, String>((ref, gameId) {
  return ref.watch(gameRepositoryProvider).watchGameById(gameId);
});

class GameController extends AutoDisposeAsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<bool> addGame(Game game) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(gameRepositoryProvider).addGame(game),
    );
    return !state.hasError;
  }

  Future<bool> updateGame(Game game) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(gameRepositoryProvider).updateGame(game),
    );
    return !state.hasError;
  }

  Future<bool> deleteGame(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(gameRepositoryProvider).deleteGame(id),
    );
    return !state.hasError;
  }
}

final gameControllerProvider =
    AutoDisposeAsyncNotifierProvider<GameController, void>(GameController.new);