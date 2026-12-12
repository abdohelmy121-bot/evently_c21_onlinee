import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LayoutService {
  var db = FirebaseFirestore.instance;

  Future<List<EventModel>> getEvents(String categoryId) async {
    List<EventModel> events = [];
    var data;
    if (categoryId == "all") {
      data = await db.collection("event").get();
    } else {
      data = await db
          .collection("event")
          .where("categoryId", isEqualTo: categoryId)
          .get();
    }

    for (var e in data.docs) {
      events.add(EventModel.fromJson(e.data()));
    }
    return events;
  }

  /// Ahmed Nemr
  Stream<QuerySnapshot<Map<String, dynamic>>> getEventsStream() {
    var data = db.collection("event").snapshots();
    return data;
  }

  /// List [userId,user,user]
  ///
  Future<void> toggleFav(EventModel event) async {
    var userId = FirebaseAuth.instance.currentUser!.uid;
    if (event.usersFav.contains(userId)) {
      event.usersFav.remove(userId);
    } else {
      event.usersFav.add(userId);
    }
    await db.collection("event").doc(event.id).update(event.toMap());
  }

  Future<List<EventModel>> getFav() async {
    List<EventModel> events = [];
    var userId = FirebaseAuth.instance.currentUser!.uid;
    var data = await db
        .collection("event")
        .where("userFav", arrayContains: userId)
        .get();

    for (var e in data.docs) {
      events.add(EventModel.fromJson(e.data()));
    }
    return events;
  }
}
