import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import '../pages/pages.dart';

/// 29-03-2026
/// Артем
/// класс для базовых настроек приложения
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: .new(375, 812),
      child: GetMaterialApp(
        theme: ThemeData.light().copyWith(
          extensions: [CustomTheme(palette: LightPalette())],
        ),
        debugShowCheckedModeBanner: false,
        home: SignUpPage(),
      ),
    );
  }
}
