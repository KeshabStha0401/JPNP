import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jpnp/presentation/providers/search_provider.dart';
import 'package:jpnp/presentation/screens/word_detail/word_detail_screen.dart';
import 'package:jpnp/presentation/widgets/vocabulary_list_item.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchResults = ref.watch(searchResultsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
      ),
      body: Column(
        children: [
          // Search input field
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) {
                ref.read(searchQueryProvider.notifier).state = value;
              },
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search by Japanese, English, or Nepali',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
          ),
          // Search results list
          Expanded(
            child: searchResults.when(
              data: (results) {
                if (results.isEmpty) {
                  return const Center(
                    child: Text('No results found'),
                  );
                }
                return ListView.builder(
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    return VocabularyListItem(
                      vocabulary: results[index],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WordDetailScreen(vocabulary: results[index]),
                          ),
                        );
                      },
                    );
                  },
                );
              },
              loading: () {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
              error: (error, stackTrace) {
                return const Center(
                  child: Text('Error'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
