import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jpnp/data/datasources/local/database_helper.dart';
import 'package:jpnp/data/models/vocabulary.dart';
import 'package:jpnp/data/repositories/vocabulary_repository.dart';

/// Provides a singleton instance of DatabaseHelper
final databaseHelperProvider = Provider((ref) => DatabaseHelper());

/// Provides a singleton instance of VocabularyRepository
final vocabularyRepositoryProvider = Provider((ref) {
  final dbHelper = ref.watch(databaseHelperProvider);
  return VocabularyRepository(dbHelper);
});

/// Manages the current search query state
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Manages the JLPT level filter state
final jlptFilterProvider = StateProvider<String?>((ref) => null);

/// Manages the parts of speech filter state
final posFilterProvider = StateProvider<String?>((ref) => null);

/// Manages the common words filter state
final isCommonFilterProvider = StateProvider<bool?>((ref) => null);

/// Provides search results based on current filters and query
/// Returns an empty list if the search query is empty
final searchResultsProvider = FutureProvider<List<Vocabulary>>((ref) async {
  final repository = ref.watch(vocabularyRepositoryProvider);
  final query = ref.watch(searchQueryProvider);
  final jlptFilter = ref.watch(jlptFilterProvider);
  final posFilter = ref.watch(posFilterProvider);
  final isCommonFilter = ref.watch(isCommonFilterProvider);

  // Return empty list if query is empty
  if (query.isEmpty) {
    return [];
  }

  return repository.searchVocabulary(
    query: query,
    jlptFilter: jlptFilter,
    posFilter: posFilter,
    isCommonFilter: isCommonFilter,
    limit: 50,
  );
});

/// Manages the currently selected vocabulary entry
final selectedVocabularyProvider = StateProvider<Vocabulary?>((ref) => null);
