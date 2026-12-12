import 'package:flutter/material.dart';

class AppCategory {
  String id;
  String name;
  String image;
  IconData icon;

  AppCategory(
      {required this.name,
      required this.id,
      required this.image,
      required this.icon});
}

List<AppCategory> categories = [
  AppCategory(
      name: "Sport",
      id: "sport",
      image: "assets/categories/Sport.png",
      icon: Icons.sports),
  AppCategory(
      name: "Birthday",
      id: "birthday",
      image: "assets/categories/Birthday.png",
      icon: Icons.baby_changing_station),
  AppCategory(
      name: "Book Club",
      id: "book_Club",
      image: "assets/categories/Book_Club.png",
      icon: Icons.book),
  AppCategory(
      name: "Meeting",
      id: "meeting",
      image: "assets/categories/Meeting.png",
      icon: Icons.meeting_room),
  AppCategory(
      name: "Exhibition",
      id: "exhibition",
      image: "assets/categories/Exhibition.png",
      icon: Icons.add_chart),
];
