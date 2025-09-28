import 'package:flutter/material.dart';

class CounterFab extends StatelessWidget {
  const CounterFab({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      tooltip: 'Increment counter',
      child: const Icon(Icons.add),
    );
  }
}
