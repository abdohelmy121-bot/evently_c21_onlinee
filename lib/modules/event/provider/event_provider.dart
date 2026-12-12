import 'package:evently_c21_online/core/constent/app_category.dart';
import 'package:evently_c21_online/core/service/toast_app.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:evently_c21_online/modules/event/services/event_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EventProvider extends ChangeNotifier {
  EventService eventService = EventService();
  int tabIndex = 0;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  AppCategory selectedCategory = categories.first;
  bool isLoading = false;

  void changeIndexTap(int index) {
    tabIndex = index;
    selectedCategory = categories[index];
    notifyListeners();
  }

  void changeDate(BuildContext context) {
    showDatePicker(
            context: context,
            firstDate: DateTime.now(),
            lastDate: DateTime.now().add(Duration(days: 365)))
        .then(
      (value) {
        selectedDate = value;
        notifyListeners();
      },
    );
  }

  void changeTime(BuildContext context) {
    showTimePicker(context: context, initialTime: TimeOfDay.now()).then(
      (value) {
        selectedTime = value;
        notifyListeners();
      },
    );
  }

  Future<void> addEvent(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    try {
      await eventService.addEvent(EventModel(
          title: titleController.text,
          date: selectedDate.toString(),
          categoryId: selectedCategory.id,
          desc: descController.text,
          time: selectedTime!.format(context)));
      isLoading = false;
      notifyListeners();
      Navigator.pop(context);
    } catch (e) {
      Toast.show(context: context, title: e.toString());
      isLoading = false;
      notifyListeners();
    }
  }

  TimeOfDay parseTime(String value) {
    final match = RegExp(
      r'^(\d{1,2}):(\d{2})(?:\s*(AM|PM))?$',
      caseSensitive: false,
    ).firstMatch(value.trim());

    if (match == null) {
      throw FormatException("Invalid time format");
    }

    int hour = int.parse(match.group(1)!);
    int minute = int.parse(match.group(2)!);

    String? period = match.group(3)?.toUpperCase();

    if (period != null) {
      if (period == "PM" && hour != 12) {
        hour += 12;
      } else if (period == "AM" && hour == 12) {
        hour = 0;
      }
    }

    return TimeOfDay(hour: hour, minute: minute);
  }

  void setEvent(EventModel event) {
    titleController.text = event.title;
    descController.text = event.desc;

    selectedDate = DateTime.parse(event.date);
    selectedTime = parseTime(event.time);

    int index = categories.indexWhere(
      (element) => element.id == event.categoryId,
    );

    if (index != -1) {
      tabIndex = index;
      selectedCategory = categories[index];
    }

    notifyListeners();
  }

  Future<void> editEvent(BuildContext context, EventModel oldEvent) async {
    isLoading = true;
    notifyListeners();

    try {
      EventModel updatedEvent = EventModel(
        id: oldEvent.id,
        title: titleController.text,
        desc: descController.text,
        date: selectedDate!.toIso8601String(),
        time: selectedTime!.format(context),
        categoryId: selectedCategory.id,
        userId: oldEvent.userId,
        usersFav: oldEvent.usersFav,
      );

      await eventService.updateEvent(updatedEvent);

      isLoading = false;
      notifyListeners();

      Navigator.pop(context);
      Navigator.pop(context);
    } catch (e) {
      isLoading = false;
      notifyListeners();

      Toast.show(
        context: context,
        title: e.toString(),
      );
    }
  }
}
