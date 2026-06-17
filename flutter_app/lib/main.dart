import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/repositories/word_repository.dart';
import 'cubit/vocabulary_cubit.dart';
import 'presentation/screens/vocabulary_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final wordRepository = WordRepository();

    return MaterialApp(
      title: 'LingoBreeze',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => VocabularyCubit(wordRepository)..loadWords(),
        child: const VocabularyScreen(),
      ),
    );
  }
}