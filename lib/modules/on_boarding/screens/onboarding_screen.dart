import 'package:evently_c21_online/core/app_provider/app_provider.dart';
import 'package:evently_c21_online/core/theme/app_colors.dart';
import 'package:evently_c21_online/l10n/app_localizations.dart';
import 'package:evently_c21_online/modules/auth/screens/login_screen.dart';
import 'package:evently_c21_online/modules/on_boarding/models/onboarding_model.dart';
import 'package:evently_c21_online/modules/start/widgets/selected_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController pageController = PageController();
  int currentindex = 0;
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppProvider>(context);
    var theme = Theme.of(context);
    var locale = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  currentindex != 0
                      ? InkWell(
                        onTap: () {
                          pageController.previousPage(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                        },
                        child: Container(
                            width: 32.w,
                            height: 32.h,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    width: 0.8, color: theme.dividerColor),
                                borderRadius: BorderRadius.circular(8.r),
                                color: theme.primaryColorDark,
                                
                                ),
                            child: Image.asset(
                              "assets/icons/Vector.png",
                              color: theme.primaryColor,
                              
                            )),
                      )
                      : SizedBox(
                          width: 32.w,
                        ),
                  Image.asset(
                    "assets/logo/logo.png",
                    width: 142.w,
                    height: 27.h,
                    color: theme.primaryColor,
                  ),
                  currentindex == 2
                      ? SizedBox(width: 60.w)
                      : InkWell(
                          onTap: () {
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(
                              builder: (context) {
                                return LoginScreen();
                              },
                            ));
                          },
                          child: SelectedWidget(
                            text: "Skip",
                            isSelected: false,
                          ),
                        )
                ],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  Center(
                    child: SmoothPageIndicator(
                      controller: pageController,
                      count: 3,
                      effect: ExpandingDotsEffect(
                        activeDotColor: AppColors.lightPrimary,
                        dotColor: Colors.grey,
                        dotHeight: 9,
                        dotWidth: 8,
                        expansionFactor: 3,
                        spacing: 12,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                    child: PageView.builder(
                      onPageChanged: (value) {
                        setState(() {
                          currentindex = value;
                        });
                      },
                      controller: pageController,
                      itemBuilder: (context, index) {
                        final onboardingmodel =
                            OnboardingModel.onboardingpages[index];
                        return Column(
                          children: [
                            Image.asset(
                              OnboardingModel.onboardingpages[index].imagepath,
                              width: 343.w,
                              height: 343.h,
                              color: theme.primaryColorLight
                            ),
                            SizedBox(
                              height: 12.h,
                            ),
                            Row(
                              children: [
                                Text(
                                  OnboardingModel.onboardingpages[index].title,
                                  style: theme.textTheme.titleLarge,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 12.h,
                            ),
                            Text(
                              OnboardingModel.onboardingpages[index].desciption,
                              style: theme.textTheme.bodyMedium,
                            ),
                            SizedBox(
                              height: 60.h,
                            ),
                          ],
                        );
                      },
                      itemCount: OnboardingModel.onboardingpages.length,
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 20, bottom: 6),
              child: Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (currentindex <
                        OnboardingModel.onboardingpages.length - 1) {
                      pageController.nextPage(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else if (currentindex == 2) {
                      Navigator.pushReplacement(context, MaterialPageRoute(
                        builder: (context) {
                          return LoginScreen();
                        },
                      ));
                    }
                  },
                  child: Center(
                    child: Text(
                      currentindex == 2 ? "Get started" : "Next",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
