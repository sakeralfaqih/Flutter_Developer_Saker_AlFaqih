import 'package:flutter/material.dart';

BoxDecoration cardStyle(BuildContext context) {
  return BoxDecoration(
    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 1.5),
    boxShadow: [
      BoxShadow(
          color: Colors.black.withValues(alpha: 0.5),
          blurRadius: 10,
          offset: Offset(0, 5))
    ],
  );
}

TextStyle titleStyle() {
  return const TextStyle(
      color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold);
}
