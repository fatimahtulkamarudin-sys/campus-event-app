import 'package:cloud_firestore/cloud_firestore.dart';

class EventModel {
  final String id;
  final String title;
  final String category;
  final String description;
  final String venue;
  final DateTime dateTime;
  final DateTime registrationDeadline;

  const EventModel ({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.venue,
    required this.dateTime,
    required this.registrationDeadline,
  });

  // Returns null if either date is missing or is not a Timestamp,
  // so one badly typed document cannot crash the whole list.
  static EventModel? fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) return null;

    final dateTime = data['dateTime'];
    final deadline = data['registrationDeadline'];
    if (dateTime is! Timestamp || deadline is! Timestamp) return null;

    return EventModel(
      id: doc.id,
      title: data['title']?.toString() ?? 'Untitled event',
      category: data['category']?.toString() ?? 'General',
      description: data['description']?.toString() ?? '',
      venue: data['venue']?.toString() ?? 'Venue to be announcced',
      // A Timestamp is one instant in time; toDate() shows it in local time.
      dateTime: dateTime.toDate(),
      registrationDeadline: deadline.toDate(),
      );
  }

  // For display only. The registration service must check the deadline again.
  bool get isRegisrationOpen => DateTime.now().isBefore(registrationDeadline);
}