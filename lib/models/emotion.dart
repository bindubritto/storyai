import 'package:flutter/material.dart';

class Emotion {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  const Emotion({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

