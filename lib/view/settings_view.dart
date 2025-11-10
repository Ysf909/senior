
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_model/settings_view_model.dart';
import '../view_model/auth_view_model.dart';
import 'info_card.dart';
import 'login_view.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SettingsViewModel(),
      child: Consumer2<SettingsViewModel, AuthViewModel>(
        builder: (context, vm, auth, _) {
          Future<void> doLogout() async {
            await vm.logout(auth);
            if (context.mounted) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginView()),
                (r) => false,
              );
            }
          }

          return Scaffold(
            appBar: AppBar(title: const Text('Settings')),
            body: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                const InfoCard(title: 'Menu', child: Column(children: [
                  ListTile(leading: Icon(Icons.person), title: Text('John Doe'), subtitle: Text('john.doe@email.com')),
                  Divider(),
                  ListTile(leading: Icon(Icons.link), title: Text('Connects')),
                  ListTile(leading: Icon(Icons.notifications), title: Text('Notifications')),
                  ListTile(leading: Icon(Icons.history), title: Text('History')),
                ])),
                const SizedBox(height: 4),
                const InfoCard(title: 'Settings', child: Column(children: [
                  ListTile(leading: Icon(Icons.language), title: Text('Language'), subtitle: Text('English')),
                  ListTile(leading: Icon(Icons.security), title: Text('Privacy')),
                  ListTile(leading: Icon(Icons.logout), title: Text('Logout'), subtitle: Text('Sign out of account')),
                ])),
                const SizedBox(height: 4),
                const InfoCard(title: 'Connects', child: ListTile(leading: Icon(Icons.account_tree), title: Text('Add connection'))),
                const SizedBox(height: 24),
                ListTile(leading: Icon(Icons.person), title: Text('Account & Profile')),
                ListTile(leading: Icon(Icons.notifications), title: Text('Notifications')),
                ListTile(leading: Icon(Icons.language), title: Text('Language')),
                ListTile(leading: Icon(Icons.color_lens), title: Text('Appearance')),
                ListTile(leading: Icon(Icons.lock), title: Text('Security')),
              ],
            ),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: vm.busy ? null : doLogout,
              icon: const Icon(Icons.logout),
              label: vm.busy ? const Text('Logging out...') : const Text('Log out'),
            ),
          );
        },
      ),
    );
  }
}
