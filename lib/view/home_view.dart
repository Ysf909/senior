
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_model/home_view_model.dart';
import 'quick_actions_bar.dart';
import 'top_profitable_user_bar.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeViewModel(),
      child: Consumer<HomeViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('Home'),
                  SizedBox(height: 8),
                  Text('Your dashboard goes here...'),
                ],
              ),
            ),
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const QuickActionsBar(),
                TopProfitableUserBar(
                  name: vm.top.name,
                  profitUsd: vm.top.profitUsd,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
