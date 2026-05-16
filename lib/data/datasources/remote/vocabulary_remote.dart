import 'package:jpnp/data/models/vocabulary.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class VocabularyRemote {
  final SupabaseClient _supabase;

  VocabularyRemote(this._supabase);

  /// Fetch all vocabulary with pagination support
  Future<List<Vocabulary>> fetchAllVocabulary({
    int limit = 100,
    int offset = 0,
  }) async {
    try {
      final response = await _supabase
          .from('vocabulary')
          .select()
          .range(offset, offset + limit - 1);

      final vocabularyList = (response as List<dynamic>)
          .map((json) => Vocabulary.fromJson(json as Map<String, dynamic>))
          .toList();

      return vocabularyList;
    } catch (e) {
      rethrow;
    }
  }

  /// Get the total count of vocabulary entries
  Future<int> getTotalVocabularyCount() async {
    try {
      final count = await _supabase
          .from('vocabulary')
          .select()
          .count(CountOption.exact);

      return count.count;
    } catch (e) {
      rethrow;
    }
  }
}
