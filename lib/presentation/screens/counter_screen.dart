import 'package:flutter/material.dart';

import '../../providers/counter_provider.dart';
import '../widgets/counter_display.dart';
import '../widgets/counter_fab.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = CounterProviderScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter MVC'),
        actions: [
          IconButton(
            onPressed: provider.reset,
            tooltip: 'Reset counter',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Center(
        child: CounterDisplay(value: provider.value),
      ),
      floatingActionButton: CounterFab(
        onPressed: provider.increment,
      ),
    );
  }
}
