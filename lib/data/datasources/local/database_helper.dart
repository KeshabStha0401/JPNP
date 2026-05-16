import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  /// Get the database instance, lazy loading on first access
  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  /// Initialize the database
  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'jpnp_database.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  /// Create tables and indexes on first database creation
  Future<void> _onCreate(Database db, int version) async {
    // Create vocabulary table
    await db.execute('''
      CREATE TABLE vocabulary (
        id INTEGER PRIMARY KEY,
        japanese TEXT NOT NULL UNIQUE,
        english TEXT NOT NULL,
        nepali TEXT NOT NULL,
        romaji TEXT,
        jlpt TEXT,
        parts_of_speech TEXT,
        writings TEXT,
        readings TEXT,
        tags TEXT,
        is_common INTEGER DEFAULT 0,
        created_at TEXT NOT NULL
      )
    ''');

    // Create indexes on vocabulary table
    await db.execute('CREATE INDEX idx_vocabulary_english ON vocabulary(english)');
    await db.execute('CREATE INDEX idx_vocabulary_nepali ON vocabulary(nepali)');
    await db.execute('CREATE INDEX idx_vocabulary_japanese ON vocabulary(japanese)');
    await db.execute('CREATE INDEX idx_vocabulary_jlpt ON vocabulary(jlpt)');
    await db.execute('CREATE INDEX idx_vocabulary_parts_of_speech ON vocabulary(parts_of_speech)');
    await db.execute('CREATE INDEX idx_vocabulary_is_common ON vocabulary(is_common)');

    // Create learned_words table
    await db.execute('''
      CREATE TABLE learned_words (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id TEXT,
        vocabulary_id INTEGER NOT NULL,
        learned_date TEXT NOT NULL,
        review_count INTEGER DEFAULT 0,
        last_reviewed TEXT,
        next_review TEXT,
        difficulty TEXT DEFAULT 'medium',
        notes TEXT,
        is_bookmarked INTEGER DEFAULT 0,
        synced_at TEXT NOT NULL,
        FOREIGN KEY (vocabulary_id) REFERENCES vocabulary(id)
      )
    ''');

    // Create indexes on learned_words table
    await db.execute('CREATE INDEX idx_learned_words_user_id ON learned_words(user_id)');
    await db.execute('CREATE INDEX idx_learned_words_vocabulary_id ON learned_words(vocabulary_id)');
    await db.execute('CREATE INDEX idx_learned_words_next_review ON learned_words(next_review)');
  }

  /// Insert a single vocabulary entry
  Future<int> insertVocabulary(Map<String, dynamic> vocabulary) async {
    final db = await database;
    return db.insert(
      'vocabulary',
      vocabulary,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Insert multiple vocabulary entries using batch API
  Future<List<int>> insertVocabularyBatch(List<Map<String, dynamic>> vocabularies) async {
    final db = await database;
    final batch = db.batch();

    for (final vocab in vocabularies) {
      batch.insert(
        'vocabulary',
        vocab,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    final results = await batch.commit();
    return results.cast<int>();
  }

  /// Search vocabulary with optional filters
  Future<List<Map<String, dynamic>>> searchVocabulary({
    String? query,
    String? jlptFilter,
    String? posFilter,
    bool? isCommonFilter,
    int limit = 50,
  }) async {
    final db = await database;
    String whereClause = '';
    List<dynamic> whereArgs = [];

    // Build search query across multiple fields
    if (query != null && query.isNotEmpty) {
      whereClause = '''
        (english LIKE ? OR nepali LIKE ? OR japanese LIKE ? OR romaji LIKE ?)
      ''';
      final searchTerm = '%$query%';
      whereArgs = [searchTerm, searchTerm, searchTerm, searchTerm];
    }

    // Add JLPT filter
    if (jlptFilter != null && jlptFilter.isNotEmpty) {
      if (whereClause.isNotEmpty) {
        whereClause += ' AND jlpt = ?';
      } else {
        whereClause = 'jlpt = ?';
      }
      whereArgs.add(jlptFilter);
    }

    // Add parts of speech filter
    if (posFilter != null && posFilter.isNotEmpty) {
      if (whereClause.isNotEmpty) {
        whereClause += ' AND parts_of_speech = ?';
      } else {
        whereClause = 'parts_of_speech = ?';
      }
      whereArgs.add(posFilter);
    }

    // Add is_common filter
    if (isCommonFilter != null) {
      final commonValue = isCommonFilter ? 1 : 0;
      if (whereClause.isNotEmpty) {
        whereClause += ' AND is_common = ?';
      } else {
        whereClause = 'is_common = ?';
      }
      whereArgs.add(commonValue);
    }

    return db.query(
      'vocabulary',
      where: whereClause.isEmpty ? null : whereClause,
      whereArgs: whereArgs.isEmpty ? null : whereArgs,
      limit: limit,
    );
  }

  /// Get a single vocabulary entry by ID
  Future<Map<String, dynamic>?> getVocabularyById(int id) async {
    final db = await database;
    final results = await db.query(
      'vocabulary',
      where: 'id = ?',
      whereArgs: [id],
    );
    return results.isNotEmpty ? results.first : null;
  }

  /// Insert a learned word entry
  Future<int> insertLearnedWord(Map<String, dynamic> learnedWord) async {
    final db = await database;
    return db.insert(
      'learned_words',
      learnedWord,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Get learned words, optionally filtered by user ID
  Future<List<Map<String, dynamic>>> getLearnedWords({String? userId}) async {
    final db = await database;
    if (userId != null && userId.isNotEmpty) {
      return db.query(
        'learned_words',
        where: 'user_id = ?',
        whereArgs: [userId],
      );
    }
    return db.query('learned_words');
  }

  /// Get count of learned words, optionally filtered by user ID
  Future<int> getLearnedWordsCount({String? userId}) async {
    final db = await database;
    String countQuery = 'SELECT COUNT(*) FROM learned_words';
    if (userId != null && userId.isNotEmpty) {
      countQuery += ' WHERE user_id = ?';
    }

    final result = await db.rawQuery(
      countQuery,
      userId != null && userId.isNotEmpty ? [userId] : null,
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Update a learned word entry
  Future<int> updateLearnedWord(Map<String, dynamic> learnedWord) async {
    final db = await database;
    return db.update(
      'learned_words',
      learnedWord,
      where: 'id = ?',
      whereArgs: [learnedWord['id']],
    );
  }

  /// Delete a learned word entry by ID
  Future<int> deleteLearnedWord(int id) async {
    final db = await database;
    return db.delete(
      'learned_words',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Close the database connection
  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}
