
import 'package:flutter/material.dart';

import 'category_widgets.dart';
import 'event_model.dart';
import 'event_service.dart';

class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback onTap;

  const EventCard({super.key, required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final main = theme.primaryColor;
    final isFav = event.favoritedBy.contains(EventService.uid);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: main.withValues(alpha: 0.4)),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                CategoryImage(category: event.category, height: 150),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: theme.scaffoldBackgroundColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      formatDay(event.date),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: main,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    event.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                IconButton(
                  onPressed: () => EventService.toggleFavorite(event),
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: main,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
