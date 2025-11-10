
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/app_theme.dart';

import 'view_model/auth_view_model.dart';
import 'view/main_page.dart';
import 'view/login_view.dart';
import 'view/signup_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Tawaqu3App());
}

class Tawaqu3App extends StatelessWidget {
  const Tawaqu3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Tawaqu3',
        theme: AppTheme.light().copyWith(
          
          
        ),
        routes: {
          '/login': (_) => const LoginView(),
          '/signup': (_) => const SignupView(),
          '/main': (_) => const MainPage(),
        },
        home: const LoginView(),
      ),
    );
  }
}
