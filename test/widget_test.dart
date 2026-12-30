import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventify_project/app.dart';

Future<void> _pumpPhoneApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(const GatherlyApp(initialRoute: '/'));
}

void main() {
  testWidgets('home categories scroll horizontally', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const GatherlyApp(initialRoute: '/dashboard'));
    await tester.pumpAndSettle();

    final horizontalList = find.byWidgetPredicate(
      (widget) =>
          widget is Scrollable &&
          widget.axisDirection == AxisDirection.right &&
          widget.physics is BouncingScrollPhysics,
    );
    expect(horizontalList, findsOneWidget);

    await tester.drag(horizontalList, const Offset(-200, 0));
    await tester.pumpAndSettle();

    expect(
      tester.state<ScrollableState>(horizontalList).position.pixels,
      greaterThan(0),
    );
  });

  testWidgets('search screen displays event cards and filters by category', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const GatherlyApp(initialRoute: '/search'));
    await tester.pumpAndSettle();

    expect(find.text('Date'), findsOneWidget);
    expect(find.text('Location'), findsOneWidget);
    expect(find.text('Category'), findsOneWidget);
    expect(find.text('Arts & Poetry Night'), findsOneWidget);
    expect(find.text('Mindful Living Workshop'), findsOneWidget);
    expect(find.text('Basketball Tournament'), findsOneWidget);
    expect(
      find.image(const AssetImage('assets/images/arts & poetry.jpg')),
      findsOneWidget,
    );

    await tester.tap(find.text('Category'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sports').last);
    await tester.pumpAndSettle();

    expect(find.text('Basketball Tournament'), findsOneWidget);
    expect(find.text('Arts & Poetry Night'), findsNothing);
  });

  testWidgets('profile route opens the profile page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GatherlyApp(initialRoute: '/profile'));
    await tester.pumpAndSettle();

    expect(find.text('Ekta Thapa'), findsOneWidget);
    expect(find.text('My Reviews'), findsOneWidget);
    expect(find.text('Profile'), findsNWidgets(2));
  });

  testWidgets('splash and onboarding lead to login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GatherlyApp());
    await tester.pumpAndSettle();

    expect(find.text('Get Started'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Discover Amazing Events'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Login Page'), findsNothing);
  });

  testWidgets('registration validates fields then opens dashboard', (
    WidgetTester tester,
  ) async {
    await _pumpPhoneApp(tester);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Register'), findsOneWidget);
    await tester.ensureVisible(find.text('Register'));
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();

    expect(find.text('Create Your Account'), findsOneWidget);
    await tester.ensureVisible(find.text('Sign Up'));
    await tester.tap(find.text('Sign Up'));
    await tester.pump();
    expect(find.text('Please fill in all fields'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'Alex Gatherly');
    await tester.enterText(find.byType(TextField).at(1), 'alex@example.com');
    await tester.enterText(find.byType(TextField).at(2), 'password123');
    await tester.enterText(find.byType(TextField).at(3), 'password123');
    await tester.ensureVisible(find.text('Sign Up'));
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(find.text('Location'), findsOneWidget);
    expect(find.text('Featured'), findsOneWidget);
  });

  testWidgets('valid login opens dashboard', (WidgetTester tester) async {
    await _pumpPhoneApp(tester);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'alex@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'password123');
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();

    expect(find.text('Location'), findsOneWidget);

    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();
    expect(find.text('My Bookings'), findsOneWidget);
    expect(find.text('Upcoming(2)'), findsOneWidget);
    expect(find.text('Basketball tournament'), findsOneWidget);
    expect(find.text('Arts & Poetry Night'), findsOneWidget);
    expect(
      find.image(const AssetImage('assets/images/arts & poetry.jpg')),
      findsOneWidget,
    );

    await tester.tap(find.text('Past(1)'));
    await tester.pumpAndSettle();
    expect(find.text('Summer Festival'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Ekta Thapa'), findsOneWidget);
    expect(find.text('My Reviews'), findsOneWidget);
    expect(find.text('Log Out'), findsOneWidget);

    await tester.tap(find.text('My Bookings'));
    await tester.pumpAndSettle();
    expect(find.text('Upcoming(2)'), findsOneWidget);
  });
}
