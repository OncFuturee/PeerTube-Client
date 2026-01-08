import 'dart:async';

class ProgressManager<T> {
  final Map<T, StreamController<double>> _controllers = {};

  Stream<double> getProgressStream(T id) {
    return _controllers
        .putIfAbsent(id, () => StreamController<double>.broadcast())
        .stream;
  }

  void setProgress(T id, double progress) {
    if (_controllers.containsKey(id)) {
      _controllers[id]!.add(progress);
    }
  }

  void dispose(T id) {
    _controllers[id]?.close();
    _controllers.remove(id);
  }

  void disposeAll() {
    for (var controller in _controllers.values) {
      controller.close();
    }
    _controllers.clear();
  }
}
