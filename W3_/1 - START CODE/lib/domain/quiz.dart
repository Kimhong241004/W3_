import 'package:uuid/uuid.dart';

var _uuid = Uuid();

class Question {
  final String id;
  final String title;
  final List<String> choices;
  final String goodChoice;

  final int points;

  Question({String? id, required this.title, required this.choices, required this.goodChoice, this.points = 1}) :
    this.id = id ?? _uuid.v4();
}

class Answer {
  final String id;
  final String questionId;
  final String answerChoice;

  Answer({String? id, required this.questionId, required this.answerChoice}) : this.id = id ?? _uuid.v4();

  bool isGood(Question question) {
    return this.answerChoice == question.goodChoice;
  }
}

class Quiz {
  final String id;
  List<Question> questions;
  List<Answer> answers = [];

  Quiz({String? id, required this.questions}) : this.id = id ?? _uuid.v4();

  void addAnswer(Answer answer) {
    this.answers.add(answer);
  }

  Question questionById(String id) => questions.firstWhere((q) => q.id == id);

  Answer answerById(String id) => answers.firstWhere((a) => a.id == id);

  int getScoreInPercentage() {
    int earnedPoints = getScoreInPoints();
    int totalPossible = 0;
    for (var q in questions) {
      totalPossible += q.points;
    }

    if (totalPossible == 0) return 0;
    return ((earnedPoints / totalPossible) * 100).toInt();
  }

  int getScoreInPoints() {
    int earned = 0;
    for (Answer answer in answers) {
      Question? q;
      for (var qq in questions) {
        if (qq.id == answer.questionId) {
          q = qq;
          break;
        }
      }
      if (q != null) {
        if (answer.isGood(q)) {
          earned += q.points;
        }
      }
    }
    return earned;
  }
}

class PlayerScore {
  final String name;
  final int points;
  final int percentage;

  PlayerScore({required this.name, required this.points, required this.percentage});
}

class Scoreboard {
  final Map<String, PlayerScore> _scores = {};

  void record(String name, int points, int percentage) {
    _scores[name] = PlayerScore(name: name, points: points, percentage: percentage);
  }

  PlayerScore? last(String name) => _scores[name];

  List<PlayerScore> getAll() => _scores.values.toList();
}