class Question {
  final int? id;
  final String text;
  final List<String> options;
  final int correctAnswerIndex;
  final String category; // ENCCEJA or CET
  final String subject;
  final String difficulty; // Easy, Medium, Hard

  Question({
    this.id,
    required this.text,
    required this.options,
    required this.correctAnswerIndex,
    required this.category,
    required this.subject,
    required this.difficulty,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'options': options.join('|'),
      'correctAnswerIndex': correctAnswerIndex,
      'category': category,
      'subject': subject,
      'difficulty': difficulty,
    };
  }

  factory Question.fromMap(Map<String, dynamic> map) {
    return Question(
      id: map['id'],
      text: map['text'],
      options: (map['options'] as String).split('|'),
      correctAnswerIndex: map['correctAnswerIndex'],
      category: map['category'],
      subject: map['subject'],
      difficulty: map['difficulty'],
    );
  }
}

class QuizResult {
  final int? id;
  final String category;
  final String subject;
  final int score;
  final int totalQuestions;
  final DateTime date;

  QuizResult({
    this.id,
    required this.category,
    required this.subject,
    required this.score,
    required this.totalQuestions,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category': category,
      'subject': subject,
      'score': score,
      'totalQuestions': totalQuestions,
      'date': date.toIso8601String(),
    };
  }

  factory QuizResult.fromMap(Map<String, dynamic> map) {
    return QuizResult(
      id: map['id'],
      category: map['category'],
      subject: map['subject'],
      score: map['score'],
      totalQuestions: map['totalQuestions'],
      date: DateTime.parse(map['date']),
    );
  }
}
