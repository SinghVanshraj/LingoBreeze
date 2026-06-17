import 'package:flutter/material.dart';
import '../../data/models/word_model.dart';

class WordCard extends StatelessWidget {
  final WordModel wordItem;

  const WordCard({Key? key, required this.wordItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              wordItem.word,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Meaning: ', style: TextStyle(fontWeight: FontWeight.w600)),
                Expanded(child: Text(wordItem.meaning)),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Text('Translation: ', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.teal)),
                Expanded(
                  child: Text(
                    wordItem.translation,
                    style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}