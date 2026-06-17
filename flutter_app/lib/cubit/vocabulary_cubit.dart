import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repositories/word_repository.dart';
import 'vocabulary_state.dart';

class VocabularyCubit extends Cubit<VocabularyState> {
  final WordRepository repository;

  VocabularyCubit(this.repository) : super(VocabularyInitial());

  Future<void> loadWords() async {
    emit(VocabularyLoading());
    try {
      final words = await repository.fetchWords();
      if (words.isEmpty) {
        emit(VocabularyEmpty());
      } else {
        emit(VocabularyLoaded(words));
      }
    } catch (e) {
      emit(VocabularyError(e.toString()));
    }
  }

  Future<void> addNewWord(String word, String meaning, String translation) async {
    try {
      await repository.saveWord(word, meaning, translation);
      await loadWords(); // Refresh list after adding successfully
    } catch (e) {
      emit(VocabularyError("Failed to add word. Please try again."));
    }
  }
}