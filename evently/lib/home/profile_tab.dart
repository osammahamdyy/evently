
import 'package:evently/auth_UI/auth_service.dart';
import 'package:evently/auth_UI/login.dart';
import 'package:evently/theme_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';


class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final main = theme.primaryColor;
    final user = FirebaseAuth.instance.currentUser;
    final name = (user?.displayName ?? '').isNotEmpty
        ? user!.displayName!
        : (user?.email ?? '');

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 16),
          CircleAvatar(
            radius: 48,
            backgroundColor: main,
            child: Text(
              name.isEmpty ? '?' : name[0].toUpperCase(),
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            name,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(user?.email ?? '', style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 24),
          _ProfileTile(
            title: 'Dark mode',
            trailing: ValueListenableBuilder<ThemeMode>(
              valueListenable: themeNotifier,
              builder: (context, mode, _) => Switch(
                value: mode == ThemeMode.dark,
                onChanged: (on) =>
                    themeNotifier.value = on ? ThemeMode.dark : ThemeMode.light,
              ),
            ),
          ),
          _ProfileTile(
            title: 'Logout',
            color: Colors.red,
            trailing: const Icon(Icons.logout, color: Colors.red),
            onTap: () async {
              await AuthService.logout();
              if (!context.mounted) return;
              Navigator.pushNamedAndRemoveUntil(
                context,
                loginScreen.routeName,
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final String title;
  final Widget trailing;
  final Color? color;
  final VoidCallback? onTap;

  const _ProfileTile({
    required this.title,
    required this.trailing,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.primaryColor.withValues(alpha: 0.3)),
      ),
      child: ListTile(
        onTap: onTap,
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.w600, color: color),
        ),
        trailing: trailing,
      ),
    );
  }
}
