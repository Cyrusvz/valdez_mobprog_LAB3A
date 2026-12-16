import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valdez_mobprog/screens/home_screen.dart';
import 'package:valdez_mobprog/screens/newsfeed_screen.dart';
import 'package:valdez_mobprog/screens/notification_screen.dart';

Widget _wrapWithScreenUtil(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(412, 715),
    minTextAdapt: true,
    splitScreenMode: true,
    builder: (_, _) => MaterialApp(home: Scaffold(body: child)),
  );
}

void main() {
  testWidgets('NewsFeedScreen configures 10 posts and renders the last post', (
    tester,
  ) async {
    await tester.pumpWidget(_wrapWithScreenUtil(const NewsFeedScreen()));
    await tester.pumpAndSettle();

    final listView = tester.widget<ListView>(find.byType(ListView));
    final delegate = listView.childrenDelegate as SliverChildBuilderDelegate;
    expect(delegate.childCount, 10);

    expect(find.text('Cyrus V'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Rafael Cruz'),
      400,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text('Rafael Cruz'), findsOneWidget);
  });

  testWidgets(
    'NotificationScreen configures 20 notifications and renders the 20th item',
    (tester) async {
      await tester.pumpWidget(_wrapWithScreenUtil(const NotificationScreen()));
      await tester.pumpAndSettle();

      final listView = tester.widget<ListView>(find.byType(ListView));
      final delegate = listView.childrenDelegate as SliverChildBuilderDelegate;
      // ListView.separated creates 2 * itemCount - 1 children (items + dividers).
      expect(delegate.childCount, 39);

      expect(find.text('Cyrus'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Kyla Fernandez'),
        300,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Kyla Fernandez'), findsOneWidget);
    },
  );

  testWidgets('HomeScreen switches from NewsFeedScreen to NotificationScreen', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(412, 715),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, _) => const MaterialApp(home: HomeScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NewsFeedScreen), findsOneWidget);
    expect(find.byType(NotificationScreen), findsNothing);

    await tester.tap(find.byIcon(Icons.notifications));
    await tester.pumpAndSettle();

    expect(find.byType(NotificationScreen), findsOneWidget);
  });
}
