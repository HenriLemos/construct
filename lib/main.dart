import 'package:flutter/material.dart';

import 'controllers/counter_controller.dart';
import 'models/counter_model.dart';
import 'presentation/screens/counter_screen.dart';
import 'providers/counter_provider.dart';

void main() {
  runApp(MyApp(counterProvider: CounterProvider(CounterController(CounterModel()))));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.counterProvider});

  final CounterProvider counterProvider;

  @override
  Widget build(BuildContext context) {
    return CounterProviderScope(
      provider: counterProvider,
      child: MaterialApp(
        title: 'Flutter MVC Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        ),
        home: const CounterScreen(),
      ),
    );
  }
}
