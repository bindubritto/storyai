import 'package:flutter/material.dart';
import '../models/emotion.dart';

class EmotionsData {
  static List<Emotion> getAllEmotions() {
    return [
      const Emotion(
        id: 'happy',
        name: 'Happy',
        icon: Icons.wb_sunny,
        color: Colors.yellow,
      ),
      const Emotion(
        id: 'sad',
        name: 'Sad',
        icon: Icons.cloud,
        color: Colors.lightBlue,
      ),
      const Emotion(
        id: 'curious',
        name: 'Curious',
        icon: Icons.search,
        color: Colors.purple,
      ),
      const Emotion(
        id: 'excited',
        name: 'Excited',
        icon: Icons.star,
        color: Colors.pink,
      ),
      const Emotion(
        id: 'tired',
        name: 'Tired',
        icon: Icons.nightlight_round,
        color: Colors.purple,
      ),
      const Emotion(
        id: 'angry',
        name: 'Angry',
        icon: Icons.mood_bad,
        color: Colors.red,
      ),
      const Emotion(
        id: 'worried',
        name: 'Worried',
        icon: Icons.sentiment_dissatisfied,
        color: Colors.orange,
      ),
      const Emotion(
        id: 'scared',
        name: 'Scared',
        icon: Icons.warning,
        color: Colors.deepOrange,
      ),
      const Emotion(
        id: 'calm',
        name: 'Calm',
        icon: Icons.water_drop,
        color: Colors.cyan,
      ),
      const Emotion(
        id: 'confused',
        name: 'Confused',
        icon: Icons.help_outline,
        color: Colors.amber,
      ),
      const Emotion(
        id: 'loved',
        name: 'Loved',
        icon: Icons.favorite,
        color: Colors.redAccent,
      ),
      const Emotion(
        id: 'frustrated',
        name: 'Frustrated',
        icon: Icons.mood,
        color: Colors.deepPurple,
      ),
      const Emotion(
        id: 'brave',
        name: 'Brave',
        icon: Icons.shield,
        color: Colors.blue,
      ),
      const Emotion(
        id: 'proud',
        name: 'Proud',
        icon: Icons.emoji_events,
        color: Colors.amber,
      ),
    ];
  }
}

