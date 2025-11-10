
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_model/main_nav_view_model.dart';
import '../view_model/auth_view_model.dart';
import 'home_view.dart';
import 'settings_view.dart';
import 'news_view.dart';
import 'trade_view.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MainNavViewModel(),
      child: Consumer2<MainNavViewModel, AuthViewModel>(
        builder: (context, nav, auth, _) {
          final pages = const [HomeView(), NewsView(), TradeView(), SettingsView()];

          return Scaffold(
            appBar: AppBar(title: const Text('Tawaqu3')),
            body: pages[nav.state.index],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: nav.state.index,
              onTap: nav.setIndex,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(icon: Icon(Icons.article_outlined), label: 'News'),
                BottomNavigationBarItem(icon: Icon(Icons.auto_graph), label: 'Trade'),
                BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
              ],
            ),
          );
        },
      ),
    );
  }
}
