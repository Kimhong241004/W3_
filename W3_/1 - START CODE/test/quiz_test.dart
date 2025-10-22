import 'package:test/test.dart';

import 'dart:io';
import '../lib/domain/quiz.dart';
import '../lib/data/quiz_repository.dart';

void main() {
  group('Quiz scoring', () {
    Quiz makeQuiz() {
      var q1 = Question(
          title: 'Capital of France?', choices: ['Paris', 'London', 'Rome'], goodChoice: 'Paris', points: 10);
      var q2 = Question(title: '2 + 2 = ?', choices: ['2', '4', '5'], goodChoice: '4', points: 50);
      return Quiz(questions: [q1, q2]);
    }

    test('All answers correct => 100%', () {
      var quiz = makeQuiz();
  quiz.addAnswer(Answer(questionId: quiz.questions[0].id, answerChoice: 'Paris'));
  quiz.addAnswer(Answer(questionId: quiz.questions[1].id, answerChoice: '4'));
      expect(quiz.getScoreInPercentage(), equals(100));
    expect(quiz.getScoreInPoints(), equals(60));
    });

    test('One correct, one wrong => 50%', () {
      var quiz = makeQuiz();
  quiz.addAnswer(Answer(questionId: quiz.questions[0].id, answerChoice: 'Paris'));
  quiz.addAnswer(Answer(questionId: quiz.questions[1].id, answerChoice: '5'));
  expect(quiz.getScoreInPercentage(), equals(((10 / 60) * 100).toInt()));
      expect(quiz.getScoreInPoints(), equals(10));
    });

    test('No correct answers => 0%', () {
      var quiz = makeQuiz();
  quiz.addAnswer(Answer(questionId: quiz.questions[0].id, answerChoice: 'London'));
  quiz.addAnswer(Answer(questionId: quiz.questions[1].id, answerChoice: '2'));
      expect(quiz.getScoreInPercentage(), equals(0));
      expect(quiz.getScoreInPoints(), equals(0));
    });
  });

  group('Scoreboard', () {
    test('Record and retrieve player scores', () {
      var board = Scoreboard();
      board.record('ALICE', 30, 50);
      board.record('BOB', 60, 100);

      var a = board.last('ALICE');
      var b = board.last('BOB');

      expect(a, isNotNull);
      expect(a!.points, equals(30));
      expect(a.percentage, equals(50));

      expect(b, isNotNull);
      expect(b!.points, equals(60));
      expect(b.percentage, equals(100));
    });
  });

    group('Repository', () {
      test('Read quiz from JSON file', () {
        // create temp file
        var tmp = File('test_tmp_quiz.json');
        tmp.writeAsStringSync('''{
    "id": "quiz1",
    "questions": [
      {"id": "q1", "title": "1+1", "choices": ["1","2"], "goodChoice": "2", "points": 5},
      {"id": "q2", "title": "Capital", "choices": ["X","Y"], "goodChoice": "Y", "points": 3}
    ]
  }
  ''');

        var repo = QuizRepository('test_tmp_quiz.json');
        var quiz = repo.readQuiz();

        expect(quiz.questions.length, equals(2));
        expect(quiz.questions[0].id, equals('q1'));

        // cleanup
        tmp.deleteSync();
      });
    });
}
