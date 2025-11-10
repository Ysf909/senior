
import 'package:flutter/foundation.dart';
import '../models/login_model.dart';
import '../services/validation.dart';
import 'auth_view_model.dart';

class LoginViewModel extends ChangeNotifier {
  LoginModel _model = const LoginModel();
  String? _emailError;
  String? _passwordError;
  String? _emailSuggestion;
  bool _busy = false;

  LoginModel get model => _model;
  String? get emailError => _emailError;
  String? get passwordError => _passwordError;
  String? get emailSuggestion => _emailSuggestion;
  bool get busy => _busy;

  void onEmailChanged(String v) {
    _model = _model.copyWith(email: v);
    _emailError = Validation.email(v);
    _emailSuggestion = _domainSuggestion(v);
    notifyListeners();
  }

  void onPasswordChanged(String v) {
    _model = _model.copyWith(password: v);
    _passwordError = Validation.password(v);
    notifyListeners();
  }

  String? _domainSuggestion(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return null;
    final dom = parts.last.toLowerCase();
    final correction = Validation.domainCorrections[dom];
    if (correction != null && correction != dom) {
      return "Did you mean @$correction?";
    }
    return null;
  }

  bool get isValid => _emailError == null && _passwordError == null && _model.email.isNotEmpty && _model.password.isNotEmpty;

  Future<bool> submit(AuthViewModel auth) async {
    _busy = true; notifyListeners();
    try { await auth.login(_model.email); return true; }
    catch (_) { return false; }
    finally { _busy = false; notifyListeners(); }
  }
}
