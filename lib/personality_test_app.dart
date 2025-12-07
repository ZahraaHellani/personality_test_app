import 'package:flutter/material.dart';
import 'screens/start_screen.dart';
import 'screens/question_screen.dart';
import 'screens/result_screen.dart';
import 'models/personality.dart';
import 'data/questions.dart';

class PersonalityTestApp extends StatefulWidget {
  const PersonalityTestApp({super.key});

  @override
  State<PersonalityTestApp> createState() => _PersonalityTestAppState();
}

class _PersonalityTestAppState extends State<PersonalityTestApp> {
  String activeScreen = 'start-screen';
  int currentQuestionIndex = 0;
  final Map<Personality, int> scores = {};

  void startTest() {
    setState(() {
      activeScreen = 'question-screen';
    });
  }

  void chooseAnswer(Personality personality) {
    scores[personality] = (scores[personality] ?? 0) + 1;

    setState(() {
      currentQuestionIndex++;
      if (currentQuestionIndex < questions.length) {
        // continue
      } else {
        activeScreen = 'result-screen';
      }
    });
  }

  void restartTest() {
    setState(() {
      activeScreen = 'start-screen';
      currentQuestionIndex = 0;
      scores.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget;
    if (activeScreen == 'start-screen') {
      screenWidget = StartScreen(startTest);
    } else if (activeScreen == 'question-screen') {
      screenWidget = QuestionScreen(
        question: questions[currentQuestionIndex],
        onSelectAnswer: chooseAnswer,
      );
    } else {
      screenWidget = ResultScreen(
        scores: scores,
        onRestart: restartTest,
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 51, 87, 109),
        body: Center(child: screenWidget),
      ),
    );
  }
}
