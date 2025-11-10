
import 'package:flutter/foundation.dart';
import '../models/main_nav_model.dart';

class MainNavViewModel extends ChangeNotifier {
  MainNavModel _state = const MainNavModel(index: 0);
  MainNavModel get state => _state;
  void setIndex(int i) { _state = _state.copyWith(index: i); notifyListeners(); }
}
