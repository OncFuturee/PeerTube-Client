import 'package:uuid/uuid.dart';

class SessionManager {
  static final SessionManager _instance = SessionManager._internal();

  factory SessionManager() => _instance;

  SessionManager._internal();

  String? _sessionId;
  DateTime? _sessionStart;

  String get sessionId {
    if (_sessionId == null ||
        _sessionStart == null ||
        DateTime.now().difference(_sessionStart!) > Duration(hours: 6)) {
      _sessionId = Uuid().v4();
      _sessionStart = DateTime.now();
    }
    return _sessionId!;
  }
}
