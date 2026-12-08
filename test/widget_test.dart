import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pulse_social/main.dart';
import 'package:pulse_social/screens/detail_screen.dart';
import 'package:pulse_social/screens/notification_screen.dart';
import 'package:pulse_social/screens/profile_screen.dart';
import 'package:pulse_social/widgets/custom_info.dart';
import 'package:pulse_social/widgets/fallback_image.dart';
import 'package:pulse_social/widgets/post_card.dart';

void main() {
  testWidgets('shows home feed and opens notifications', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    expect(find.text('GOOFIE LIFE STYLE'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Friends'), findsNothing);
    expect(find.text('Watch'), findsNothing);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Goofie love'), findsOneWidget);

    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsWidgets);
    expect(find.text('Mark all read'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Vienne Erryl Lamanilao'), findsWidgets);
  });

  testWidgets('profile displays configurable name and follower counts', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(412, 715),
        builder: (_, child) => const MaterialApp(
          home: ProfileScreen(
            profileName: 'Ada Lovelace',
            followers: 42,
            following: 7,
          ),
        ),
      ),
    );

    expect(find.text('Ada Lovelace'), findsWidgets);
    expect(find.text('42'), findsOneWidget);
    expect(find.text('7'), findsOneWidget);
  });

  testWidgets('empty image values show the fallback icon', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SizedBox(
          width: 100,
          height: 100,
          child: FallbackImage(assetPath: ' ', imageUrl: ''),
        ),
      ),
    );

    expect(find.byIcon(Icons.image_outlined), findsOneWidget);
  });

  testWidgets('post card opens its detail screen and detail likes increment', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(412, 715),
        builder: (_, child) => const MaterialApp(
          home: Scaffold(
            body: PostCard(
              userName: 'Ada Lovelace',
              postContent: 'A sample post',
              date: 'Today',
              numOfLikes: 10,
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('A sample post'));
    await tester.pumpAndSettle();

    expect(find.byType(DetailScreen), findsOneWidget);
    expect(find.text('10'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.thumb_up_outlined));
    await tester.pumpAndSettle();

    expect(find.text('11'), findsOneWidget);
  });

  testWidgets('feed posts have at least 200 likes', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    expect(find.text('200'), findsOneWidget);
  });

  testWidgets('notification avatars fall back and open post details', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(412, 715),
        builder: (_, child) =>
            const MaterialApp(home: Scaffold(body: NotificationScreen())),
      ),
    );

    expect(find.byIcon(Icons.person), findsWidgets);

    final reactionNotification = find.byWidgetPredicate(
      (widget) => widget is NotificationWidget && widget.name == 'Taylor Cruz',
    );
    await tester.scrollUntilVisible(reactionNotification, 300);
    await tester.tap(reactionNotification);
    await tester.pumpAndSettle();

    expect(find.byType(DetailScreen), findsOneWidget);
    expect(
      find.text('KEEP YOUR EYES OPEN, GO FOR IT, AND NEVER GIVE UP.'),
      findsOneWidget,
    );
    final detailScreen = tester.widget<DetailScreen>(find.byType(DetailScreen));
    expect(detailScreen.userName, ProfileScreen.defaultProfileName);
    expect(detailScreen.imageAsset, 'assents/images/newsfeed_post.jpg');
    expect(detailScreen.numOfLikes, 3000);
  });
}
