import 'package:evently_c21_online/core/constent/app_category.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:evently_c21_online/modules/event/screens/edit_event_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventDetailsScreen extends StatelessWidget {
  final EventModel event;
   EventDetailsScreen({super.key, required this.event});
String? user = FirebaseAuth.instance.currentUser?.uid;
  @override
  Widget build(BuildContext context) {
    
    var theme = Theme.of(context);
    var category =
        categories.firstWhere((element) => element.id == event.categoryId);
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                    width: 32.w,
                    height: 32.h,
                    decoration: BoxDecoration(
                        border:
                            Border.all(width: 0.8, color: theme.dividerColor),
                        borderRadius: BorderRadius.circular(8.r),
                        color: theme.primaryColorDark),
                    child: Image.asset(
                      "assets/icons/Vector.png",
                    )),
              ),
            ],
          ),
        ),
        leadingWidth: 70.w,
        title: Center(child:  Text("Event Details",style: theme.textTheme.bodyMedium,)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
               event.userId == user ? InkWell(
                  onTap: () {
                    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EditEventScreen(event: event)),
    );
                  },
                  child: Container(
                      width: 32.w,
                      height: 32.h,
                      decoration: BoxDecoration(
                          border:
                              Border.all(width: 0.8, color: theme.dividerColor),
                          borderRadius: BorderRadius.circular(8.r),
                          color: theme.primaryColorDark),
                      child: Image.asset(
                        "assets/icons/edit.png",
                      )),
                ):SizedBox(),
                SizedBox(
                  width: 10.w,
                ),
                InkWell(
                  onTap: () {},
                  child: Container(
                      width: 32.w,
                      height: 32.h,
                      decoration: BoxDecoration(
                          border:
                              Border.all(width: 0.8, color: theme.dividerColor),
                          borderRadius: BorderRadius.circular(8.r),
                          color: theme.primaryColorDark),
                      child: Image.asset(
                        "assets/icons/trash.png",
                      )),
                ),
              ],
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: Image.asset(
                category.image,
                height: 193.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 16.h),
            Text(event.title,
                style: theme.textTheme.titleLarge!.copyWith(fontSize: 22.sp)),
            SizedBox(height: 12.h),
            Container(
                height: 60.h,
                decoration: BoxDecoration(
                    border: Border.all(width: 0.8, color: theme.dividerColor),
                    borderRadius: BorderRadius.circular(8.r),
                    color: theme.primaryColorDark),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Image.asset(
                        "assets/icons/calendar-add.png",
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                            DateFormat("dd / MMMM")
                                .format(DateTime.parse(event.date)),
                            style: theme.textTheme.titleLarge!
                                .copyWith(fontSize: 17.sp)),
                        Row(
                          children: [
                            Text(event.time),
                            SizedBox(
                              width: 45.w,
                            )
                          ],
                        ),
                      ],
                    )
                  ],
                )),
            SizedBox(height: 16.h),
            Text("Description",
                style: theme.textTheme.titleLarge!.copyWith(fontSize: 16.sp)),
            SizedBox(height: 8.h),
            Container(
              width: 343.w,
              decoration: BoxDecoration(
                  border: Border.all(width: 0.8, color: theme.dividerColor),
                  borderRadius: BorderRadius.circular(8.r),
                  color: theme.primaryColorDark),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(event.desc),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
