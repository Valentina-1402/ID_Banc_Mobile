// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_message.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/core/widgets/inline_loader.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in.dart';

class MyApp extends StatefulWidget {
  MyApp({
    super.key,
    required this.initialRoute,
    required this.continueOnboardingScreen,
  });

  final String initialRoute;
  final String continueOnboardingScreen;

  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String? overlayTitle;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // Posthog().screen(screenName: "Home Screen");
    return GlobalLoaderOverlay(
      useDefaultLoading: false,
      overlayWholeScreen: true,
      overlayWidgetBuilder: (_) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InlineLoader(strokeColor: Color.fromRGBO(33, 113, 253, 1)),
              SizedBox(height: 30),
              if (overlayTitle != null)
                AppText(
                  overlayTitle!,
                  color: kDarkGreyTextColor,
                  size: 16,
                  weight: FontWeight.w500,
                ),
            ],
          ),
        );
      },
      overlayColor: kWhite,
      // overlayOpacity: 0.85,
      child: MaterialApp(
        title: "IdBanc",
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: kFontFamily,
          scaffoldBackgroundColor: kWhite,
          appBarTheme: AppBarTheme(
            color: kWhite,
            systemOverlayStyle: SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
          ),
        ),
        navigatorKey: app<AppNavigator>().key,
        onGenerateRoute: onGenerateRoute,
        initialRoute: widget.initialRoute,
        builder: (_, Widget? child) =>
            AppMessage(child: child ?? SignInScreen()),
      ),
    );
  }

  void showLoaderOverlay(String title) {
    setState(() => overlayTitle = title);
    context.loaderOverlay.show();
  }

  void hideLoaderOverLay() {
    context.loaderOverlay.hide();
  }
}
