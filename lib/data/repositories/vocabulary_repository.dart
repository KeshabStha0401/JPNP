import 'package:jpnp/data/datasources/local/database_helper.dart';
import 'package:jpnp/data/models/vocabulary.dart';

/// Repository for vocabulary-related database operations
class VocabularyRepository {
  final DatabaseHelper _databaseHelper;

  VocabularyRepository(this._databaseHelper);

  /// Search vocabulary with optional filters
  /// Returns a list of Vocabulary matching the search criteria
  ///
  /// Parameters:
  /// - query: search term to match against english, nepali, japanese, or romaji
  /// - jlptFilter: optional JLPT level filter (e.g., 'N5', 'N4')
  /// - posFilter: optional parts of speech filter
  /// - isCommonFilter: optional filter for common words
  /// - limit: maximum number of results (default 50)
  Future<List<Vocabulary>> searchVocabulary({
    required String query,
    String? jlptFilter,
    String? posFilter,
    bool? isCommonFilter,
    int limit = 50,
  }) async {
    final results = await _databaseHelper.searchVocabulary(
      query: query,
      jlptFilter: jlptFilter,
      posFilter: posFilter,
      isCommonFilter: isCommonFilter,
      limit: limit,
    );

    return results
        .map((map) => _mapToVocabulary(map))
        .toList();
  }

  /// Get a single vocabulary entry by ID
  /// Returns null if not found
  Future<Vocabulary?> getVocabularyById(int id) async {
    final result = await _databaseHelper.getVocabularyById(id);
    if (result == null) {
      return null;
    }
    return _mapToVocabulary(result);
  }

  /// Load multiple vocabulary entries in batch
  /// This is useful for initial data seeding or bulk imports
  Future<void> loadInitialVocabulary(List<Map<String, dynamic>> vocab) async {
    // Convert Vocabulary objects to SQLite format if needed
    final sqliteMaps = vocab.map((item) {
      return {
        'id': item['id'],
        'japanese': item['japanese'],
        'english': item['english'],
        'nepali': item['nepali'],
        'romaji': item['romaji'],
        'jlpt': item['jlpt'],
        'parts_of_speech': item['partsOfSpeech'] ?? item['parts_of_speech'],
        'writings': item['writings'],
        'readings': item['readings'],
        'tags': item['tags'],
        'is_common': item['isCommon'] ?? 0,
        'created_at': item['createdAt'] is String
            ? item['createdAt']
            : (item['createdAt'] as DateTime).toIso8601String(),
      };
    }).toList();

    await _databaseHelper.insertVocabularyBatch(sqliteMaps);
  }

  /// Convert a SQLite map to a Vocabulary object
  /// Handles the conversion from snake_case (database) to camelCase (model)
  Vocabulary _mapToVocabulary(Map<String, dynamic> map) {
    return Vocabulary(
      id: map['id'] as int,
      japanese: map['japanese'] as String,
      english: map['english'] as String,
      nepali: map['nepali'] as String,
      romaji: map['romaji'] as String?,
      jlpt: map['jlpt'] as String?,
      partsOfSpeech: map['parts_of_speech'] as String?,
      writings: map['writings'] as String?,
      readings: map['readings'] as String?,
      tags: map['tags'] as String?,
      isCommon: (map['is_common'] as int?) == 1,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}
