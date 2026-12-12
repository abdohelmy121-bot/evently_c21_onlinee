import 'package:firebase_auth/firebase_auth.dart';

class EventModel {
  String id;
  String title;
  String desc;
  String categoryId;
  String time;
  String date;
  List<String> usersFav;
  String? userId = "";

  EventModel(
      {this.id = "",
      required this.title,
      required this.date,
      required this.categoryId,
      required this.desc,
      required this.time,
      this.usersFav = const [],
      this.userId});

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "desc": desc,
      "categoryId": categoryId,
      "time": time,
      "date": date,
      "userId": FirebaseAuth.instance.currentUser!.uid,
      "userFav": usersFav
    };
  }

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
        id: json["id"],
        title: json["title"],
        date: json["date"],
        categoryId: json["categoryId"],
        desc: json["desc"],
        userId: json["userId"],
        usersFav: json["userFav"].map<String>((e){
          return e.toString();
        }).toList() ?? [],
        time: json["time"]);
  }
}
