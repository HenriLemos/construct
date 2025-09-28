import '../models/counter_model.dart';

class CounterController {
  CounterController(this._model);

  final CounterModel _model;

  int get value => _model.value;

  void increment() {
    _model.increment();
  }

  void reset() {
    _model.reset();
  }
}
