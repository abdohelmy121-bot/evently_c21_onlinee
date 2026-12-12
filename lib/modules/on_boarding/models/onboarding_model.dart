import 'package:flutter/material.dart';

class OnboardingModel {
  final String imagepath;
  final String title;
  final String desciption;
  const OnboardingModel(
      {required this.imagepath, required this.title, required this.desciption});

  static List<OnboardingModel> onboardingpages = [
    OnboardingModel(
        imagepath: "assets/images/hot-trending.png",
        title: "Find Events That Inspire You",
        desciption:
            "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you."),
    OnboardingModel(
        imagepath: "assets/images/being-creative.png",
        title: "Effortless Event Planning",
        desciption:
            "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.\n"),
    OnboardingModel(
        imagepath: "assets/images/being-creative (1).png",
        title: "Connect with Friends & Share \nMoments",
        desciption:
            "Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories."),        
  ];
}
