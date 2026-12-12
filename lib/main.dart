import 'package:evently_c21_online/core/app_provider/app_provider.dart';
import 'package:evently_c21_online/core/theme/app_theme.dart';
import 'package:evently_c21_online/modules/splash/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'package:google_sign_in/google_sign_in.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await ScreenUtil.ensureScreenSize();
  await GoogleSignIn.instance.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return ChangeNotifierProvider(
          create: (context) => AppProvider(),
          builder: (context, child) {
            var provider = Provider.of<AppProvider>(context);
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              localizationsDelegates: [
                AppLocalizations.delegate, // Add this line
                ...GlobalMaterialLocalizations.delegates,
              ],
              supportedLocales: [
                Locale('en'), // English
                Locale('ar'), // Arabic
              ],
              locale: Locale(provider.langCode),
              themeMode: provider.themeMode,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              home: SplashScreen(),
            );
          },
        );
      },
    );
  }
}
