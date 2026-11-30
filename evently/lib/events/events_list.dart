
import 'package:flutter/material.dart';

import 'event_card.dart';
import 'event_details_screen.dart';
import 'event_model.dart';
import 'event_service.dart';


class EventsList extends StatefulWidget {
  final bool Function(Event event) filter;
  final String emptyText;

  const EventsList({
    super.key,
    required this.filter,
    this.emptyText = 'No events yet',
  });

  @override
  State<EventsList> createState() => _EventsListState();
}

class _EventsListState extends State<EventsList> {
  late final Stream<List<Event>> _stream = EventService.stream();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Event>>(
      stream: _stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Something went wrong:\n${snapshot.error}',
              textAlign: TextAlign.center,
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final events = snapshot.data!.where(widget.filter).toList();
        if (events.isEmpty) return Center(child: Text(widget.emptyText));

        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 90),
          itemCount: events.length,
          itemBuilder: (context, i) => EventCard(
            event: events[i],
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => EventDetailsScreen(eventId: events[i].id),
              ),
            ),
          ),
        );
      },
    );
  }
}
