import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'constants.dart';
import 'screens/home.screen.dart';
import 'screens/post_card.dart';
import 'screens/profile_screen.dart';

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
          title: 'Pulse Social',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: fbPrimary,
              primary: fbPrimary,
              secondary: fbSecondary,
            ),
            scaffoldBackgroundColor: const Color(0xFFF7F7FC),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFFFFFFFF),
              foregroundColor: fbDarkPrimary,
            ),
          ),
          initialRoute: "/home",
          routes: {
            "/newsfeed": (context) => const PostCardScreen(),
            "/home": (context) => const HomeScreen(),
            "/profile": (context) => const ProfileScreen(),
          },
        ); // MaterialApp
      },
    ); // ScreenUtilInit
  }
}
