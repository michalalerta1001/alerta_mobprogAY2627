import 'package:alerta/screens/notification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:alerta/screens/home_screen.dart';
import 'package:alerta/screens/newsfeed_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Facebook Replication",
          initialRoute: "/home",
          routes: {
            "/home": (context) => const HomeScreen(),
            "/newsfeed": (context) => const NewsfeedScreen(),
            "/notifications": (context) => const NotificationScreen(),
          },
        );
      },
    );
  }
}
