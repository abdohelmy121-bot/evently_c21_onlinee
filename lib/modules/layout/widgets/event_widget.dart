import 'package:evently_c21_online/core/constent/app_category.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:evently_c21_online/modules/event/screens/event_details_screen.dart';
import 'package:evently_c21_online/modules/layout/services/layout_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class EventWidget extends StatelessWidget {
  EventModel event;
  Function(void Function()) update;
  EventWidget({super.key, required this.event,required this.update});

  @override
  Widget build(BuildContext context) {
    bool isFav =
        event.usersFav.contains(FirebaseAuth.instance.currentUser!.uid);
    var theme = Theme.of(context);
    var category =
        categories.firstWhere((element) => element.id == event.categoryId);
    return 
    GestureDetector(
      onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EventDetailsScreen(event: event)),
    );
  },
      child: Container(
        padding: EdgeInsets.all(16),
        width: 343.w,
        height: 193.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: theme.dividerColor),
            image: DecorationImage(
                image: AssetImage(category.image), fit: BoxFit.cover)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(16.r)),
              child: Text(
                DateFormat("dd / MMM").format(DateTime.parse(event.date)),
                style: theme.textTheme.titleMedium,
              ),
            ),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(16.r)),
              child: Row(
                children: [
                  Expanded(
                      child: Text(
                    event.title,
                    style: theme.textTheme.titleLarge!.copyWith(fontSize: 16.sp),
                  )),
                  Text(event.usersFav.length.toString(),style: TextStyle(
                    color: theme.primaryColor
                  ),),
                  SizedBox(width: 4,),
                  InkWell(
                    onTap: ()async {
                      await LayoutService().toggleFav(event);
                      update((){});
                    },
                    child: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border_rounded,
                      color: theme.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
