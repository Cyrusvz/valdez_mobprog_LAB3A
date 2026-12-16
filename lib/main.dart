import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'constants.dart';
import '/screens/home_screen.dart';
import '/screens/newsfeed_screen.dart';

void main() => runApp(const valdezFacebook());

class valdezFacebook extends StatelessWidget {
  const valdezFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: FB_PRIMARY,
      brightness: Brightness.light,
      primary: FB_PRIMARY,
      onPrimary: FB_TEXT_COLOR_WHITE,
      secondary: FB_SECONDARY,
      surface: appSurface,
      onSurface: appTextPrimary,
    );

    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'facebook Replication',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: colorScheme,
            scaffoldBackgroundColor: appBackground,
            dividerColor: appBorder,
            dividerTheme: const DividerThemeData(
              color: appBorder,
              thickness: 1,
              space: 1,
            ),
            cardTheme: CardThemeData(
              color: appSurface,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: appBorder),
              ),
            ),
            bottomSheetTheme: const BottomSheetThemeData(
              backgroundColor: appSurface,
              surfaceTintColor: Colors.transparent,
            ),
          ),
          initialRoute: '/home',
          routes: {
            '/newsfeed' :(context) => const NewsFeedScreen(),
            '/home':(context) => const  HomeScreen(),
          },
        );
      },
    );
  }
}
