import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/event_model.dart';

class EventService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Live list of events, earliest first.
  Stream<List<EventModel>> watchEvents() {
    return _firestore
    .collection('events')
    .orderBy('dateTime')
    .snapshots()
    .map((snapshot) {
      // Offline with nothing cached gives an empty result, not an error,
      // so raise one to show the network message instead of "no events".
      if (snapshot.docs.isEmpty && snapshot.metadata.isFromCache) {
        throw FirebaseException(
          plugin: 'cloud_firestore',
          code: 'unavailable',
        );
      }
      return snapshot.docs
      .map(EventModel.fromFirestore)
      .whereType<EventModel>()
      .toList();
    });
  }
}