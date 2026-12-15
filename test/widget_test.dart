import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:islami_c21_online/core/routes/app_routes.dart';
import 'package:islami_c21_online/main.dart';
import 'package:islami_c21_online/ui/home/home_screen.dart';
import 'package:islami_c21_online/ui/home/tabs/quran_tab.dart';
import 'package:islami_c21_online/ui/home/tabs/sebha_tab.dart';
import 'package:islami_c21_online/ui/onboarding/onboarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  void setSize(WidgetTester tester, Size size) {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<void> press(WidgetTester tester, String button) async {
    await tester.tap(find.text(button));
    await tester.pumpAndSettle();
  }

  Future<void> completeTour(WidgetTester tester) async {
    for (var i = 0; i < 4; i++) {
      await press(tester, 'Next');
    }
    await press(tester, 'Finish');
  }

  Future<void> openTab(WidgetTester tester, int index) async {
    final icons = find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.byType(ImageIcon),
    );
    await tester.tap(icons.at(index));
    await tester.pumpAndSettle();
  }

  String count(WidgetTester tester) =>
      tester.widget<Text>(find.byKey(const Key('count'))).data!;

  testWidgets(
    'First run supports swiping, going back, and completing the tour',
    (tester) async {
      setSize(tester, const Size(320, 568));
      await tester.pumpWidget(const MyApp());
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingScreen), findsOneWidget);
      expect(find.text('Back'), findsNothing);
      await tester.drag(find.byType(PageView), const Offset(-280, 0));
      await tester.pumpAndSettle();
      expect(find.text('Our community'), findsOneWidget);
      await press(tester, 'Back');
      expect(find.text('Welcome to Islami'), findsOneWidget);
      await completeTour(tester);
      expect(find.byType(QuranTab), findsOneWidget);
      final preferences = await SharedPreferences.getInstance();
      expect(preferences.getBool(OnboardingScreen.completedKey), isTrue);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Completed tour opens Home on the next launch', (tester) async {
    setSize(tester, const Size(390, 844));
    SharedPreferences.setMockInitialValues({
      OnboardingScreen.completedKey: true,
    });
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(OnboardingScreen), findsNothing);
  });

  testWidgets('Each dhikr gets 33 taps, then the cycle repeats', (
    tester,
  ) async {
    setSize(tester, const Size(568, 320));
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: SebhaTab())),
    );
    expect(count(tester), '0');
    const milestones = {
      1: ('سبحان الله', '1'),
      33: ('سبحان الله', '33'),
      34: ('الحمد لله', '1'),
      66: ('الحمد لله', '33'),
      67: ('الله أكبر', '1'),
      99: ('الله أكبر', '33'),
      100: ('سبحان الله', '1'),
    };
    for (int i = 1; i <= 100; i++) {
      await tester.tap(find.byKey(const Key('beads')));
      await tester.pump(const Duration(milliseconds: 200));
      if (milestones.containsKey(i)) {
        final (prayer, value) = milestones[i]!;
        expect(find.text(prayer), findsOneWidget, reason: 'tap $i');
        expect(count(tester), value, reason: 'tap $i');
        final rotation = tester.widget<AnimatedRotation>(
          find.byType(AnimatedRotation),
        );
        expect(rotation.turns, closeTo(i / 33, 0.0001));
      }
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('Switching tabs or replaying the tour keeps the count', (
    tester,
  ) async {
    setSize(tester, const Size(320, 568));
    await tester.pumpWidget(
      MaterialApp(
        home: const HomeScreen(),
        routes: {AppRoutes.onboarding: (_) => const OnboardingScreen()},
      ),
    );
    await tester.pumpAndSettle();
    await openTab(tester, 2);
    await tester.tap(find.byKey(const Key('beads')));
    await tester.pumpAndSettle();
    expect(count(tester), '1');
    await openTab(tester, 0);
    expect(find.byType(QuranTab), findsOneWidget);
    await openTab(tester, 2);
    expect(count(tester), '1');
    await tester.tap(find.byTooltip('Replay introduction'));
    await tester.pumpAndSettle();
    await completeTour(tester);
    expect(count(tester), '1');
    expect(tester.takeException(), isNull);
  });
}
