import 'package:flutter/material.dart';
import '../models/personality.dart';

class ResultScreen extends StatelessWidget {
  final Map<Personality, int> scores;
  final void Function() onRestart;

  const ResultScreen({
    required this.scores,
    required this.onRestart,
    super.key,
  });

  Personality? get topPersonality {
    if (scores.isEmpty) return null;
    return scores.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
  }

  String get personalityEmoji {
    switch (topPersonality) {
      case Personality.thinker:
        return '🧠';
      case Personality.feeler:
        return '💖';
      case Personality.planner:
        return '📅';
      case Personality.adventurer:
        return '🗺';
      default:
        return '';
    }
  }

  String get personalityTraits {
    switch (topPersonality) {
      case Personality.thinker:
        return 'Logical, curious, and focused on ideas.';
      case Personality.feeler:
        return 'Empathetic, warm, and emotionally aware.';
      case Personality.planner:
        return 'Organized, goal-driven, and detail-oriented.';
      case Personality.adventurer:
        return 'Energetic, spontaneous, and open to new experiences.';
      default:
        return 'You are a unique mix!';
    }
  }

  @override
  Widget build(BuildContext context) {
    final message = topPersonality != null
        ? 'You are a\n${topPersonality!.name[0].toUpperCase()}${topPersonality!.name.substring(1)}'
        : 'You are a unique mix!';

    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            message,
            style: const TextStyle(
              fontSize: 26,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            personalityEmoji,
            style: const TextStyle(fontSize: 40),
          ),
          const SizedBox(height: 10),
          Text(
            personalityTraits,
            style: const TextStyle(fontSize: 18, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: onRestart,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text('Take the Test Again'),
          ),
        ],
      ),
    );
  }
}
