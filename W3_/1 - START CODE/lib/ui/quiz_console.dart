import 'dart:io';

import '../domain/quiz.dart';

class QuizConsole {
  Quiz quiz;
  Scoreboard scoreboard = Scoreboard();

  QuizConsole({required this.quiz});

  void startQuiz() {
    print('--- Welcome to the Quiz ---\n');

    while (true) {
      stdout.write('Your name: ');
      String? name = stdin.readLineSync();
      if (name == null || name.isEmpty) break;

      int points = runForPlayer(name);
      int percent = quiz.getScoreInPercentage();
      scoreboard.record(name, points, percent);

      print('Player: $name\tScore:$points');

      quiz.answers.clear();
    }

    print('--- Quiz Finished ---');
  }

  int runForPlayer(String name) {
    print('\nPlayer: $name');
    for (var question in quiz.questions) {
      print('Question: ${question.title} - ( ${question.points} points)');
      print('Choices: ${question.choices}');
      stdout.write('Your answer: ');
      String? userInput = stdin.readLineSync();

      if (userInput != null && userInput.isNotEmpty) {
        Answer answer = Answer(questionId: question.id, answerChoice: userInput);
        quiz.addAnswer(answer);
      } else {
        print('No answer entered. Skipping question.');
      }

      print('');
    }

    int points = quiz.getScoreInPoints();
    int percent = quiz.getScoreInPercentage();
    print('$name, your score in percentage: $percent %');
    print('$name, your score in points: $points');
    return points;
  }
}
 