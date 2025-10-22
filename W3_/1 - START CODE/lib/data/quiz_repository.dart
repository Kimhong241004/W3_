import 'dart:convert';
import 'dart:io';

import '../domain/quiz.dart';

class QuizRepository {
  final String filePath;

  QuizRepository(this.filePath);

  Quiz readQuiz() {
    final file = File(filePath);
    final content = file.readAsStringSync();
    final data = jsonDecode(content) as Map<String, dynamic>;

    var questionsJson = data['questions'] as List<dynamic>;
    var questions = questionsJson.map((q) {
      return Question(
        id: q['id'],
        title: q['title'],
        choices: List<String>.from(q['choices']),
        goodChoice: q['goodChoice'],
        points: q['points'] ?? 1,
      );
    }).toList();

    return Quiz(id: data['id'], questions: questions);
  }
}
