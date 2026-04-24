import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthProvider auth = context.watch<AuthProvider>();
    final ThemeProvider theme = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Logged in: ${auth.isLoggedIn}'),
            const SizedBox(height: 8),
            Text('User: ${auth.currentUser ?? 'None'}'),
            const SizedBox(height: 16),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: const Text('Dark mode'),
              subtitle: Text(theme.isDarkMode ? 'Enabled' : 'Disabled'),
              value: theme.isDarkMode,
              onChanged: (bool value) {
                context.read<ThemeProvider>().setDarkMode(value);
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: auth.logout,
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
