
import 'package:flutter/foundation.dart';
import 'auth_view_model.dart';

class SettingsViewModel extends ChangeNotifier {
  bool _busy = false;
  bool get busy => _busy;
  Future<void> logout(AuthViewModel auth) async {
    _busy = true; notifyListeners();
    try { await auth.logout(); } finally { _busy = false; notifyListeners(); }
  }
}
