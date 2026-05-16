import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:jpnp/data/datasources/local/database_helper.dart';
import 'package:jpnp/data/models/vocabulary.dart';
import 'package:jpnp/data/repositories/vocabulary_repository.dart';

void main() {
  setUpAll(() {
    // Initialize sqflite for unit tests
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('VocabularyRepository', () {
    late DatabaseHelper databaseHelper;
    late VocabularyRepository vocabularyRepository;

    setUp(() async {
      databaseHelper = DatabaseHelper();
      vocabularyRepository = VocabularyRepository(databaseHelper);
    });

    tearDown(() async {
      await databaseHelper.close();
    });

    test('searchVocabulary returns empty list for empty query', () async {
      final results = await vocabularyRepository.searchVocabulary(
        query: '',
      );

      expect(results, isEmpty);
    });

    test('searchVocabulary filters by JLPT level', () async {
      // Insert test vocabulary with N5 JLPT level
      final testVocabMap = {
        'id': 1,
        'japanese': '手',
        'english': 'hand',
        'nepali': 'हात',
        'romaji': 'te',
        'jlpt': 'N5',
        'parts_of_speech': 'noun',
        'writings': null,
        'readings': null,
        'tags': null,
        'is_common': 1,
        'created_at': DateTime.now().toIso8601String(),
      };

      await databaseHelper.insertVocabulary(testVocabMap);

      // Search with the query 'hand' and filter by N5
      final results = await vocabularyRepository.searchVocabulary(
        query: 'hand',
        jlptFilter: 'N5',
      );

      expect(results, isNotEmpty);
      expect(results.length, greaterThan(0));
      expect(results.first.jlpt, equals('N5'));
      expect(results.first.english.toLowerCase(), contains('hand'));
    });
  });
}
