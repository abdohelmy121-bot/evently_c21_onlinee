import 'package:evently_c21_online/core/app_provider/app_provider.dart';
import 'package:evently_c21_online/core/service/toast_app.dart';
import 'package:evently_c21_online/modules/auth/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var user = FirebaseAuth.instance.currentUser!;
    var provider = Provider.of<AppProvider>(context);
    var theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SafeArea(
        child: Column(
          children: [
            Center(child: Image.asset("assets/images/route.png")),
            SizedBox(
              height: 16.h,
            ),
            Text(
              user.displayName ?? "",
              style: theme.textTheme.titleLarge,
            ),
            SizedBox(
              height: 8.h,
            ),
            Text(user.email ?? ""),
            SizedBox(
              height: 32.h,
            ),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.primaryColorDark,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                children: [
                  Expanded(
                      child: Text(
                    "Dark Mode",
                    style:
                        theme.textTheme.titleLarge!.copyWith(fontSize: 16.sp),
                  )),
                  SizedBox(
                    width: 36.w,
                    height: 20.h,
                    child: Transform.scale(
                      scale: 0.8,
                      child: Switch(
                        activeColor: theme.primaryColor,
                        trackColor: WidgetStatePropertyAll(
                            theme.primaryColor.withOpacity(0.2)),
                        value: provider.themeMode == ThemeMode.dark,
                        onChanged: (value) {
                          provider.changeTheme(
                              value ? ThemeMode.dark : ThemeMode.light);
                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 16.h,
            ),
            InkWell(
              onTap: () {
                showModalBottomSheet(
                  showDragHandle: true,
                  backgroundColor: theme.primaryColorDark,
                  context: context,
                  builder: (context) {
                    return Container(
                      height: 150.h,
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(color: theme.primaryColorDark),
                      child: Column(
                        // mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              provider.changeLanguage("ar");
                            },
                            child: Row(
                              children: [
                                Expanded(child: Text("Arabic")),
                                if (provider.langCode == "ar")
                                  Icon(
                                    Icons.check,
                                    color: theme.primaryColor,
                                  )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          InkWell(
                            onTap: () {
                              provider.changeLanguage("en");
                            },
                            child: Row(
                              children: [
                                Expanded(child: Text("English")),
                                if (provider.langCode == "en")
                                  Icon(
                                    Icons.check,
                                    color: theme.primaryColor,
                                  )
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.primaryColorDark,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  children: [
                    Expanded(
                        child: Text(
                      "Language",
                      style:
                          theme.textTheme.titleLarge!.copyWith(fontSize: 16.sp),
                    )),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: theme.primaryColor,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 16.h,
            ),
            InkWell(
              onTap: () {
                FirebaseAuth.instance.signOut();
                Navigator.pushReplacement(context, MaterialPageRoute(
                  builder: (context) {
                    return LoginScreen();
                  },
                ));
              },
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.primaryColorDark,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  children: [
                    Expanded(
                        child: Text(
                      "Logout",
                      style:
                          theme.textTheme.titleLarge!.copyWith(fontSize: 16.sp),
                    )),
                    Icon(
                      Icons.logout,
                      color: Colors.red,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
