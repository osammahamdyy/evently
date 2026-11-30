import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'event_model.dart';


class EventService {
  EventService._();

  static final _events = FirebaseFirestore.instance.collection('events');

  static String get uid => FirebaseAuth.instance.currentUser?.uid ?? '';
  static Stream<List<Event>> stream() {
    return _events
        .orderBy('date')
        .snapshots()
        .map((snap) => snap.docs.map(Event.fromDoc).toList());
  }

  /// Live version of one event (null if it was deleted).
  static Stream<Event?> watch(String id) {
    return _events
        .doc(id)
        .snapshots()
        .map((doc) => doc.exists ? Event.fromDoc(doc) : null);
  }

  static Future<void> add({
    required String title,
    required String description,
    required String category,
    required DateTime date,
  }) {
    return _events.add({
      'title': title,
      'description': description,
      'category': category,
      'date': Timestamp.fromDate(date),
      'createdBy': uid,
      'favoritedBy': <String>[],
    });
  }

  static Future<void> update(
    String id, {
    required String title,
    required String description,
    required String category,
    required DateTime date,
  }) {
    return _events.doc(id).update({
      'title': title,
      'description': description,
      'category': category,
      'date': Timestamp.fromDate(date),
    });
  }

  static Future<void> delete(String id) => _events.doc(id).delete();

  static Future<void> toggleFavorite(Event event) {
    final isFav = event.favoritedBy.contains(uid);
    return _events.doc(event.id).update({
      'favoritedBy': isFav
          ? FieldValue.arrayRemove([uid])
          : FieldValue.arrayUnion([uid]),
    });
  }
}
