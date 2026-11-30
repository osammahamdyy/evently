
import 'package:evently/events/event_model.dart';
import 'package:evently/events/event_service.dart';
import 'package:evently/events/events_list.dart';
import 'package:flutter/material.dart';


class FavouriteTab extends StatefulWidget {
  const FavouriteTab({super.key});

  @override
  State<FavouriteTab> createState() => _FavouriteTabState();
}

class _FavouriteTabState extends State<FavouriteTab> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        children: [
          TextField(
            onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
            decoration: InputDecoration(
              hintText: 'Search for event',
              suffixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Theme.of(context).colorScheme.surface,
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: EventsList(
              emptyText: 'No favourite events yet',
              filter: (Event e) =>
                  e.favoritedBy.contains(EventService.uid) &&
                  e.title.toLowerCase().contains(_query),
            ),
          ),
        ],
      ),
    );
  }
}
