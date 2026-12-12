import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';

class EventService {
  var db = FirebaseFirestore.instance;

  Future<void> addEvent(EventModel event) async {
    var doc =  db.collection("event").doc();
    event.id = doc.id;
    await doc.set(event.toMap());
  }

  Future<void> updateEvent(EventModel event) async {
  await db.collection("event").doc(event.id).update(event.toMap());
}
}
