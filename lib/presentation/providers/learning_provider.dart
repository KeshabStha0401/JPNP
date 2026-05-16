import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jpnp/data/datasources/local/database_helper.dart';
import 'package:jpnp/data/models/learned_word.dart';
import 'package:jpnp/data/repositories/learning_repository.dart';

/// Provides a singleton instance of LearningRepository
final learningRepositoryProvider = Provider((ref) {
  final dbHelper = DatabaseHelper();
  return LearningRepository(dbHelper);
});

/// Provides the count of learned words
final learnedWordsCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(learningRepositoryProvider);
  return repository.getLearnedWordsCount();
});

/// Provides a list of all learned words
final learnedWordsProvider = FutureProvider<List<LearnedWord>>((ref) async {
  final repository = ref.watch(learningRepositoryProvider);
  return repository.getLearnedWords();
});
