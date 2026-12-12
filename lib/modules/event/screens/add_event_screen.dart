import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:evently_c21_online/modules/event/provider/event_provider.dart';
import 'package:evently_c21_online/modules/event/services/event_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/constent/app_category.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return ChangeNotifierProvider(
      create: (context) => EventProvider(),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Add Event"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Consumer<EventProvider>(
              builder: (context, provider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: Image.asset(
                            provider.selectedCategory.image,
                            height: 193.h,
                            width: 343.w,
                          )),
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    DefaultTabController(
                        length: categories.length,
                        child: TabBar(
                            isScrollable: true,
                            tabAlignment: TabAlignment.start,
                            dividerColor: Colors.transparent,
                            indicatorColor: Colors.transparent,
                            labelPadding: EdgeInsets.all(4),
                            onTap: provider.changeIndexTap,
                            tabs: categories.map(
                              (e) {
                                int index = categories.indexOf(e);
                                return Tab(
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        top: 8.h,
                                        right: 16.w,
                                        left: 16.w,
                                        bottom: 8.h),
                                    decoration: BoxDecoration(
                                        color: provider.tabIndex == index
                                            ? theme.primaryColor
                                            : theme.primaryColorDark,
                                        borderRadius:
                                            BorderRadius.circular(16.r)),
                                    child: Row(
                                      children: [
                                        Icon(e.icon,
                                            color: provider.tabIndex == index
                                                ? Colors.white
                                                : theme.primaryColor),
                                        SizedBox(
                                          width: 8,
                                        ),
                                        Text(
                                          e.name,
                                          style: TextStyle(
                                              color: provider.tabIndex == index
                                                  ? Colors.white
                                                  : theme.primaryColor),
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ).toList())),
                    SizedBox(
                      height: 16.h,
                    ),
                    Text(
                      "Title",
                      style:
                          theme.textTheme.titleLarge!.copyWith(fontSize: 16.sp),
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    TextFormField(
                      controller: provider.titleController,
                      decoration: InputDecoration(hintText: "Event title"),
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    Text(
                      "Description",
                      style:
                          theme.textTheme.titleLarge!.copyWith(fontSize: 16.sp),
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    SizedBox(
                      height: 168.h,
                      child: TextFormField(
                        controller: provider.descController,
                        minLines: null,
                        maxLines: null,
                        expands: true,
                        textAlignVertical: TextAlignVertical.top,
                        decoration:
                            InputDecoration(hintText: "Event Description"),
                      ),
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.date_range,
                          color: theme.primaryColor,
                        ),
                        SizedBox(
                          width: 8.w,
                        ),
                        Text(
                          "Event Date",
                          style: theme.textTheme.titleLarge!
                              .copyWith(fontSize: 16.sp),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {
                            provider.changeDate(context);
                          },
                          child: Text(
                            provider.selectedDate == null
                                ? "Choose Date"
                                : DateFormat("dd / MM / yyyy")
                                    .format(provider.selectedDate!),
                            style: theme.textTheme.titleMedium!.copyWith(
                                fontSize: 16.sp,
                                decoration: TextDecoration.underline,
                                decorationColor: theme.primaryColor),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.timer,
                          color: theme.primaryColor,
                        ),
                        SizedBox(
                          width: 8.w,
                        ),
                        Text(
                          "Event Time",
                          style: theme.textTheme.titleLarge!
                              .copyWith(fontSize: 16.sp),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {
                            provider.changeTime(context);
                          },
                          child: Text(
                            provider.selectedTime == null
                                ? "Choose Time"
                                : provider.selectedTime!.format(context),
                            style: theme.textTheme.titleMedium!.copyWith(
                                fontSize: 16.sp,
                                decoration: TextDecoration.underline,
                                decorationColor: theme.primaryColor),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    ElevatedButton(
                        onPressed: provider.isLoading
                            ? null
                            : () {
                                provider.addEvent(context);
                              },
                        child: Center(
                            child: provider.isLoading
                                ? CircularProgressIndicator()
                                : Text("Add Event")))
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
