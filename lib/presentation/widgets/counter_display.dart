import 'package:flutter/material.dart';

class CounterDisplay extends StatelessWidget {
  const CounterDisplay({super.key, required this.value});

  final int value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'You have pushed the button this many times:',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        Text(
          '$value',
          style: theme.textTheme.displayMedium,
        ),
      ],
    );
  }
}
