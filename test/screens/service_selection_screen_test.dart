import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/models/salon.dart';
import 'package:my_app/models/service.dart';
import 'package:my_app/models/stylist.dart';
import 'package:my_app/models/profile.dart';
import 'package:my_app/providers/salon_providers.dart';
import 'package:my_app/screens/booking_flow_screen.dart';
import 'package:my_app/screens/service_selection_screen.dart';
import '../test_helpers.dart';

// Mocks
class MockNavigatorObserver extends Mock implements NavigatorObserver {}

void main() {
  group('ServiceSelectionScreen', () {
    late MockNavigatorObserver mockNavigatorObserver;

    final testSalon = Salon(id: 1, name: 'Test Salon');

    final testServices = [
      Service(id: 101, name: 'Haircut', durationMinutes: 30, price: 25.0),
      Service(id: 102, name: 'Beard Trim', durationMinutes: 15, price: 15.0),
      Service(id: 103, name: 'Coloring', durationMinutes: 90, price: 80.0),
    ];

    final testStylists = [
      Stylist(id: 1, profileId: 'p1', profile: Profile(id: 'p1', fullName: 'Stylist A')),
      Stylist(id: 2, profileId: 'p2', profile: Profile(id: 'p2', fullName: 'Stylist B')),
    ];

    setUpAll(() {
      registerTestHelpers();
    });

    setUp(() {
      mockNavigatorObserver = MockNavigatorObserver();
      // Register fallback for Map<int, Stylist?> if needed in Navigator calls
      registerFallbackValue(<int, Stylist?>{});
    });

    Widget createServiceSelectionScreen() {
      return ProviderScope(
        overrides: [
          salonServicesProvider(testSalon.id).overrideWith((ref) => Future.value(testServices)),
          salonStylistsProvider(testSalon.id).overrideWith((ref) => Future.value(testStylists)),
        ],
        child: MaterialApp(
          home: ServiceSelectionScreen(salon: testSalon),
          navigatorObservers: [mockNavigatorObserver],
        ),
      );
    }

    testWidgets('renders services correctly', (tester) async {
      await tester.pumpWidget(createServiceSelectionScreen());
      await tester.pumpAndSettle(); // Wait for FutureProviders to resolve

      expect(find.text('Select Services'), findsOneWidget);
      expect(find.text('Haircut'), findsOneWidget);
      expect(find.text('Beard Trim'), findsOneWidget);
      expect(find.text('Coloring'), findsOneWidget);
      expect(find.byType(CheckboxListTile), findsNWidgets(3));
      expect(find.text('0 Services selected'), findsOneWidget);
      expect(find.text('Total: \$0.00'), findsOneWidget);
      expect(tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed, isNull);
    });

    testWidgets('selecting a service updates total price and enables continue button', (tester) async {
      await tester.pumpWidget(createServiceSelectionScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Haircut'));
      await tester.pump();

      expect(find.text('1 Services selected'), findsOneWidget);
      expect(find.text('Total: \$25.00'), findsOneWidget);
      expect(tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed, isNotNull);
    });

    testWidgets('selecting multiple services updates total price', (tester) async {
      await tester.pumpWidget(createServiceSelectionScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Haircut'));
      await tester.pump();
      await tester.tap(find.text('Beard Trim'));
      await tester.pump();

      expect(find.text('2 Services selected'), findsOneWidget);
      expect(find.text('Total: \$40.00'), findsOneWidget); // 25 + 15
    });

    testWidgets('deselecting a service updates total price', (tester) async {
      await tester.pumpWidget(createServiceSelectionScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Haircut'));
      await tester.pump();
      expect(find.text('Total: \$25.00'), findsOneWidget);

      await tester.tap(find.text('Haircut')); // Deselect
      await tester.pump();

      expect(find.text('0 Services selected'), findsOneWidget);
      expect(find.text('Total: \$0.00'), findsOneWidget);
      expect(tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed, isNull);
    });

    testWidgets('selecting a service shows stylist dropdown', (tester) async {
      await tester.pumpWidget(createServiceSelectionScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Haircut'));
      await tester.pump();

      expect(find.text('Choose Stylist (Optional)'), findsOneWidget);
      expect(find.byType(DropdownButtonFormField<Stylist>), findsOneWidget);
    });

    testWidgets('selecting a stylist from dropdown updates selectedStylists', (tester) async {
      await tester.pumpWidget(createServiceSelectionScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Haircut'));
      await tester.pump();

      await tester.tap(find.byType(DropdownButtonFormField<Stylist>).first);
      await tester.pumpAndSettle(); // Open dropdown

      await tester.tap(find.text('Stylist A').last); // Select Stylist A
      await tester.pumpAndSettle();

      // Verify that the dropdown now shows Stylist A
      expect(find.text('Stylist A'), findsOneWidget);
    });

    testWidgets('tapping "Continue" navigates to BookingFlowScreen with correct data', (tester) async {
      await tester.pumpWidget(createServiceSelectionScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Haircut'));
      await tester.pump();
      await tester.tap(find.text('Beard Trim'));
      await tester.pump();

      await tester.tap(find.byType(DropdownButtonFormField<Stylist>).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Stylist A').last);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.byType(BookingFlowScreen), findsOneWidget);
      final screen = tester.widget<BookingFlowScreen>(find.byType(BookingFlowScreen));
      expect(screen.salon, testSalon);
      expect(screen.selectedServices.length, 2);
      expect(screen.selectedServices.any((s) => s.id == 101), true);
      expect(screen.selectedServices.any((s) => s.id == 102), true);
      expect(screen.selectedStylists.length, 1);
      expect(screen.selectedStylists[101]?.id, 1); // Service 101 assigned to Stylist 1
    });

    testWidgets('renders loading indicator for services', (tester) async {
      await tester.pumpWidget(ProviderScope(
        overrides: [
          salonServicesProvider(testSalon.id).overrideWith((ref) => Future.delayed(const Duration(seconds: 1), () => testServices)),
          salonStylistsProvider(testSalon.id).overrideWith((ref) => Future.value(testStylists)),
        ],
        child: MaterialApp(
          home: ServiceSelectionScreen(salon: testSalon),
          navigatorObservers: [mockNavigatorObserver],
        ),
      ));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('renders error message for services', (tester) async {
      await tester.pumpWidget(ProviderScope(
        overrides: [
          salonServicesProvider(testSalon.id).overrideWith((ref) => Future.error(Exception('Failed to load services'))),
          salonStylistsProvider(testSalon.id).overrideWith((ref) => Future.value(testStylists)),
        ],
        child: MaterialApp(
          home: ServiceSelectionScreen(salon: testSalon),
          navigatorObservers: [mockNavigatorObserver],
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.text('Error: Exception: Failed to load services'), findsOneWidget);
    });
  });
}