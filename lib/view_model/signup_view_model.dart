
import 'package:flutter/foundation.dart';
import '../models/signup_model.dart';
import '../services/validation.dart';
import 'auth_view_model.dart';

class SignupViewModel extends ChangeNotifier {
  SignupModel _model = const SignupModel();
  String? _emailError;
  String? _passwordError;
  String? _confirmError;
  String? _emailSuggestion;
  bool _busy = false;

  SignupModel get model => _model;
  String? get emailError => _emailError;
  String? get passwordError => _passwordError;
  String? get confirmError => _confirmError;
  String? get emailSuggestion => _emailSuggestion;
  bool get busy => _busy;

  void onEmailChanged(String v) {
    _model = _model.copyWith(email: v);
    _emailError = Validation.email(v);
    _emailSuggestion = _domainSuggestion(v);
    _confirmError = Validation.confirmPassword(_model.confirm, _model.password);
    notifyListeners();
  }

  void onPasswordChanged(String v) {
    _model = _model.copyWith(password: v);
    _passwordError = Validation.password(v);
    _confirmError = Validation.confirmPassword(_model.confirm, v);
    notifyListeners();
  }

  void onConfirmChanged(String v) {
    _model = _model.copyWith(confirm: v);
    _confirmError = Validation.confirmPassword(v, _model.password);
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

  bool get isValid =>
      _emailError == null &&
      _passwordError == null &&
      _confirmError == null &&
      _model.email.isNotEmpty &&
      _model.password.isNotEmpty &&
      _model.confirm.isNotEmpty;

  Future<bool> submit(AuthViewModel auth) async {
    _busy = true; notifyListeners();
    try { await auth.login(_model.email); return true; }
    catch (_) { return false; }
    finally { _busy = false; notifyListeners(); }
  }
}
