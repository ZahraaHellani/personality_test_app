import 'package:flutter/material.dart';
import '../models/question.dart';
import '../models/personality.dart';

class QuestionScreen extends StatelessWidget {
  final Question question;
  final void Function(Personality) onSelectAnswer;

  const QuestionScreen({
    required this.question,
    required this.onSelectAnswer,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(question.text, style: const TextStyle(fontSize: 22, color: Colors.white),textAlign: TextAlign.center,),
          const SizedBox(height: 30),
          ...question.shuffledAnswers.map((answer) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 173, 157, 255),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () => onSelectAnswer(answer.personality),
                  child: Text(answer.text),
                ),),);}),],),);}}
