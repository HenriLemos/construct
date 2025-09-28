import 'package:flutter/widgets.dart';

import '../controllers/counter_controller.dart';

class CounterProvider extends ChangeNotifier {
  CounterProvider(this._controller);

  final CounterController _controller;

  int get value => _controller.value;

  void increment() {
    _controller.increment();
    notifyListeners();
  }

  void reset() {
    _controller.reset();
    notifyListeners();
  }
}

class CounterProviderScope extends InheritedNotifier<CounterProvider> {
  const CounterProviderScope({
    super.key,
    required CounterProvider provider,
    required Widget child,
  }) : super(notifier: provider, child: child);

  static CounterProvider of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<CounterProviderScope>();
    assert(scope != null, 'CounterProviderScope not found in context');
    return scope!.notifier!;
  }
}
