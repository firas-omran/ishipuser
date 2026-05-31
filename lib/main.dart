import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/routes.dart';
import 'package:ishipuserapp/routes.dart';
import 'package:ishipuserapp/theme/dark_theme.dart';
import 'package:ishipuserapp/theme/light_theme.dart';
import 'controllers/app_controller.dart';
import 'initial_binding.dart';

void main() async {
  final AppController appController = Get.put(AppController());
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(393, 857),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (ctx, child) => GetCupertinoApp(
        initialBinding: InitialBinding(),
        debugShowCheckedModeBanner: false,
        //theme: appController.isDarkMode?darkTheme:lightTheme,
        //home: SplashPage(),
        getPages: AppRouting.routes(),
        initialRoute: '/',
      ),
    );
  }
}
