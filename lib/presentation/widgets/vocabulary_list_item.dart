import 'package:flutter/material.dart';
import 'package:jpnp/data/models/vocabulary.dart';

class VocabularyListItem extends StatelessWidget {
  final Vocabulary vocabulary;
  final VoidCallback onTap;

  const VocabularyListItem({
    super.key,
    required this.vocabulary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: ListTile(
        onTap: onTap,
        title: Text(
          vocabulary.japanese,
          style: const TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8.0),
            Text(
              vocabulary.english,
              style: const TextStyle(fontSize: 14.0),
            ),
            Text(
              vocabulary.nepali,
              style: const TextStyle(fontSize: 14.0),
            ),
          ],
        ),
        trailing: vocabulary.jlpt != null
            ? Chip(
                label: Text(vocabulary.jlpt!),
                backgroundColor: Colors.blue.shade100,
              )
            : null,
      ),
    );
  }
}
