import 'answer.dart';

class Question {
  final String text;
  final List<Answer> answers;

  const Question({
    required this.text,
    required this.answers,
  });

  List<Answer> get shuffledAnswers {
    List<Answer> list = List.of(answers);
    list.shuffle();
    return list;
  }
}
