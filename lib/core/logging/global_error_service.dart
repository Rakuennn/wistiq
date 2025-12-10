import 'dart:async';

class GlobalErrorService {
  static final GlobalErrorService _instance = GlobalErrorService._internal();

  factory GlobalErrorService() {
    return _instance;
  }

  GlobalErrorService._internal();

  final _errorController = StreamController<String>.broadcast();

  Stream<String> get errorStream => _errorController.stream;

  void showMessage(String message) {
    _errorController.add(message);
  }

  void dispose() {
    _errorController.close();
  }
}
