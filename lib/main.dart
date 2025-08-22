import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'app/routes/app.pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // iPhone X làm chuẩn
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: "Base Flutter + GetX + Ads + Responsive",
          debugShowCheckedModeBanner: false,
          initialRoute: AppPages.initial,
          getPages: AppPages.routes,
          theme: ThemeData(
            fontFamily: 'WorkSans',
            textTheme: const TextTheme(
              bodyMedium: TextStyle(fontSize: 16),
              titleLarge: TextStyle(fontWeight: FontWeight.normal),
            ),
          ),
        );
      },
    );
  }
}
