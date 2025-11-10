
import 'package:flutter/foundation.dart';
import '../models/top_profitable_user.dart';

class HomeViewModel extends ChangeNotifier {
  TopProfitableUser _top = const TopProfitableUser(name: 'Trader Alpha', profitUsd: 1532.75);
  TopProfitableUser get top => _top;
  void setTop(TopProfitableUser u) { _top = u; notifyListeners(); }
}
