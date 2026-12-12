import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../services/layout_service.dart';
import '../widgets/event_widget.dart';

class FavScreen extends StatelessWidget {
  const FavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              StatefulBuilder(
                builder: (context, update) {
                  return FutureBuilder(
                    future: LayoutService().getFav(),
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
      ),
    );
  }
}
