import 'package:cloud_firestore/cloud_firestore.dart';

const List<String> eventCategories = ['Book club', 'Sport', 'Birthday', 'Meeting', 'Exhibition'];

class Event {
  final String id;
  final String title;
  final String description;
  final String category;
  final String createdBy; // uid of the user who created the event
  final DateTime date; // date and time together
  final List<String> favoritedBy; // uids of users who liked it

  const Event({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.createdBy,
    required this.date,
    required this.favoritedBy,
  });

  factory Event.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return Event(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      category: data['category'] ?? eventCategories.first,
      createdBy: data['createdBy'] ?? '',
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      favoritedBy: List<String>.from(data['favoritedBy'] ?? const []),
    );
  }
}

const _months = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

/// 21 Jan
String formatDay(DateTime d) => '${d.day} ${_months[d.month - 1].substring(0, 3)}';

/// 21 January 2026
String formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

/// 12:30 PM
String formatTime(DateTime d) {
  final hour = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final minute = d.minute.toString().padLeft(2, '0');
  final period = d.hour < 12 ? 'AM' : 'PM';
  return '$hour:$minute $period';
}
