
import 'package:evently/events/category_widgets.dart';
import 'package:evently/events/event_model.dart';
import 'package:evently/events/events_list.dart';
import 'package:evently/theme_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';




class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String _selected = 'All';

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final name = (user?.displayName ?? '').isNotEmpty
        ? user!.displayName!
        : (user?.email ?? '');
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Welcome Back ☀', style: TextStyle(fontSize: 12)),
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                onPressed: () => themeNotifier.value =
                    isDark ? ThemeMode.light : ThemeMode.dark,
              ),
            ],
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final c in ['All', ...eventCategories])
                  CategoryChip(
                    label: c,
                    selected: _selected == c,
                    onTap: () => setState(() => _selected = c),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: EventsList(
              filter: (Event e) => _selected == 'All' || e.category == _selected,
            ),
          ),
        ],
      ),
    );
  }
}
