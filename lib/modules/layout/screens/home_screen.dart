import 'package:evently_c21_online/core/app_provider/app_provider.dart';
import 'package:evently_c21_online/core/constent/app_category.dart';
import 'package:evently_c21_online/core/service/toast_app.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:evently_c21_online/modules/layout/services/layout_service.dart';
import 'package:evently_c21_online/modules/layout/widgets/event_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    var user = FirebaseAuth.instance.currentUser!;
    var theme = Theme.of(context);
    var provider = Provider.of<AppProvider>(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Welcome Back ✨"),
                      Text(
                        user.displayName ?? "",
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
                Image.asset(
                  provider.themeMode == ThemeMode.light
                      ? "assets/images/sun.png"
                      : "assets/images/moon.png",
                  color: theme.primaryColor,
                  width: 26.w,
                ),
                SizedBox(
                  width: 8.w,
                ),
                Container(
                  height: 40.h,
                  padding: EdgeInsets.only(
                      top: 4.h, right: 8.w, left: 8.w, bottom: 4.h),
                  decoration: BoxDecoration(
                    color: theme.primaryColor,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Center(
                      child: Text(
                    provider.langCode.toUpperCase(),
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600),
                  )),
                )
              ],
            ),
            DefaultTabController(
                length: categories.length + 1,
                child: TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    dividerColor: Colors.transparent,
                    indicatorColor: Colors.transparent,
                    labelPadding: EdgeInsets.all(4),
                    onTap: (value) {
                      tabIndex = value;
                      setState(() {});
                    },
                    tabs: [
                      Tab(
                        child: Container(
                          padding: EdgeInsets.only(
                              top: 8.h, right: 16.w, left: 16.w, bottom: 8.h),
                          decoration: BoxDecoration(
                              color: tabIndex == 0
                                  ? theme.primaryColor
                                  : theme.primaryColorDark,
                              borderRadius: BorderRadius.circular(16.r)),
                          child: Row(
                            children: [
                              Icon(Icons.menu,
                                  color: tabIndex == 0
                                      ? Colors.white
                                      : theme.primaryColor),
                              SizedBox(
                                width: 8,
                              ),
                              Text(
                                "All",
                                style: TextStyle(
                                    color: tabIndex == 0
                                        ? Colors.white
                                        : theme.primaryColor),
                              )
                            ],
                          ),
                        ),
                      ),
                      ...categories.map(
                        (e) {
                          int index = categories.indexOf(e) + 1;
                          return Tab(
                            child: Container(
                              padding: EdgeInsets.only(
                                  top: 8.h,
                                  right: 16.w,
                                  left: 16.w,
                                  bottom: 8.h),
                              decoration: BoxDecoration(
                                  color: tabIndex == index
                                      ? theme.primaryColor
                                      : theme.primaryColorDark,
                                  borderRadius: BorderRadius.circular(16.r)),
                              child: Row(
                                children: [
                                  Icon(e.icon,
                                      color: tabIndex == index
                                          ? Colors.white
                                          : theme.primaryColor),
                                  SizedBox(
                                    width: 8,
                                  ),
                                  Text(
                                    e.name,
                                    style: TextStyle(
                                        color: tabIndex == index
                                            ? Colors.white
                                            : theme.primaryColor),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ).toList()
                    ])),
            StatefulBuilder(
              builder: (context, update) {
                return FutureBuilder(
                  future: LayoutService().getEvents(
                      tabIndex == 0 ? "all" : categories[tabIndex - 1].id),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      var events = snapshot.data ?? [];
                      return Expanded(
                          child: RefreshIndicator(
                        onRefresh: () async {
                          update(() {});
                        },
                        child: ListView.separated(
                            itemBuilder: (context, index) {
                              // var event =
                              //     EventModel.fromJson(events[index].data());
                              // print(event.date);
                              return EventWidget(
                                event: events[index],
                                update: update,
                              );
                            },
                            separatorBuilder: (context, index) {
                              return SizedBox(
                                height: 8.h,
                              );
                            },
                            itemCount: events.length),
                      ));
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text(snapshot.error.toString()),
                      );
                    } else {
                      return Center(child: CircularProgressIndicator());
                    }
                  },
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
