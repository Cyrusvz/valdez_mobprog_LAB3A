import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,

      appBar: AppBar(
        backgroundColor: appSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: appBorder, height: 1, thickness: 1),
        ),
        // myName comes from profile_screen.dart, so you only edit it in one place
        title: Text(
          myName.trim().isEmpty ? 'No name' : myName,
          style: TextStyle(
            color: FB_PRIMARY,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: FB_DARK_PRIMARY),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.message, color: FB_DARK_PRIMARY),
          ),
        ],
      ),

      body: PageView(
        controller: pageController,
        onPageChanged: (page) {
          setState(() {
            selectedIndex = page;
          });
        },
        children: const [
          NewsFeedScreen(),
          NotificationScreen(),
          ProfileScreen(),
        ],
      ),

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: appBorder)),
        ),
        child: BottomNavigationBar(
          backgroundColor: appSurface,
          elevation: 0,
          currentIndex: selectedIndex,
          onTap: (value) {
            setState(() {
              selectedIndex = value;
            });
            pageController.jumpToPage(value);
          },
          selectedItemColor: FB_PRIMARY,
          unselectedItemColor: appTextSecondary,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications),
              label: 'Notifications',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
