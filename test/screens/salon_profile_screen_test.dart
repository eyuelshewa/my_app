import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/models/salon.dart';
import 'package:my_app/models/service.dart';
import 'package:my_app/models/review.dart';
import 'package:my_app/models/profile.dart';
import 'package:my_app/providers/salon_providers.dart';
import 'package:my_app/screens/salon_profile_screen.dart';
import 'package:my_app/screens/service_selection_screen.dart';
import '../test_helpers.dart';

// Mocks
class MockNavigatorObserver extends Mock implements NavigatorObserver {}

void main() {
  group('SalonProfileScreen', () {
    late MockNavigatorObserver mockNavigatorObserver;

    final testSalon = Salon(
      id: 1,
      name: 'Test Salon',
      description: 'A fantastic salon.',
      address: '123 Test St',
      rating: 4.8,
      imageUrl: 'http://example.com/salon.jpg',
    );

    final testServices = [
      Service(id: 101, name: 'Haircut', durationMinutes: 30, price: 25.0),
      Service(id: 102, name: 'Coloring', durationMinutes: 90, price: 80.0),
    ];

    final testReviews = [
      Review(
        id: 1,
        bookingId: 1,
        customerId: 'user1',
        salonId: 1,
        rating: 5,
        comment: 'Great experience!',
        customer: Profile(id: 'user1', fullName: 'John Doe'),
      ),
      Review(
        id: 2,
        bookingId: 2,
        customerId: 'user2',
        salonId: 1,
        rating: 4,
        comment: 'Good service.',
        customer: Profile(id: 'user2', fullName: 'Jane Smith'),
      ),
    ];

    setUpAll(() {
      registerTestHelpers();
    });

    setUp(() {
      mockNavigatorObserver = MockNavigatorObserver();
    });

    Widget createSalonProfileScreen() {
      return ProviderScope(
        overrides: [
          salonServicesProvider(testSalon.id).overrideWith((ref) => Future.value(testServices)),
          salonReviewsProvider(testSalon.id).overrideWith((ref) => Future.value(testReviews)),
        ],
        child: MaterialApp(
          home: SalonProfileScreen(salon: testSalon),
          navigatorObservers: [mockNavigatorObserver],
        ),
      );
    }

    testWidgets('renders salon details, services, and reviews', (tester) async {
      await tester.pumpWidget(createSalonProfileScreen());
      await tester.pumpAndSettle(); // Wait for FutureProviders to resolve

      expect(find.text('Test Salon'), findsOneWidget); // Changed from findsNWidgets(2)
      expect(find.text('A fantastic salon.'), findsOneWidget);
      expect(find.text('123 Test St'), findsOneWidget);
      expect(find.text('4.8'), findsOneWidget);

      // Services
      expect(find.text('Services'), findsOneWidget);
      expect(find.text('Haircut'), findsOneWidget);
      expect(find.text('30 mins'), findsOneWidget);
      expect(find.text('\$25.00'), findsOneWidget);
      expect(find.text('Coloring'), findsOneWidget);
      expect(find.text('90 mins'), findsOneWidget);
      expect(find.text('\$80.00'), findsOneWidget);

      // Reviews
      expect(find.text('Reviews'), findsOneWidget);
      expect(find.text('John Doe'), findsOneWidget);
      expect(find.text('Great experience!'), findsOneWidget);
      expect(find.text('Jane Smith'), findsOneWidget);
      expect(find.byIcon(Icons.star), findsNWidgets(9)); // 5 for 1st review, 4 for 2nd (amber)
    });

    testWidgets('tapping "Book Services" navigates to ServiceSelectionScreen', (tester) async {
      await tester.pumpWidget(createSalonProfileScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Book Services'));
      await tester.pumpAndSettle();

      verify(() => mockNavigatorObserver.didPush(any(that: isRoute<ServiceSelectionScreen>()), any()));
      expect(find.byType(ServiceSelectionScreen), findsOneWidget);
    });

    testWidgets('renders loading indicator for services', (tester) async {
      await tester.pumpWidget(ProviderScope(
        overrides: [
          salonServicesProvider(testSalon.id).overrideWith((ref) => Future.delayed(const Duration(seconds: 1), () => testServices)),
          salonReviewsProvider(testSalon.id).overrideWith((ref) => Future.value(testReviews)),
        ],
        child: MaterialApp(
          home: SalonProfileScreen(salon: testSalon),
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
          salonReviewsProvider(testSalon.id).overrideWith((ref) => Future.value(testReviews)),
        ],
        child: MaterialApp(
          home: SalonProfileScreen(salon: testSalon),
          navigatorObservers: [mockNavigatorObserver],
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.text('Error: Exception: Failed to load services'), findsOneWidget);
    });

    testWidgets('renders error message for reviews', (tester) async {
      await tester.pumpWidget(ProviderScope(
        overrides: [
          salonServicesProvider(testSalon.id).overrideWith((ref) => Future.value(testServices)),
          salonReviewsProvider(testSalon.id).overrideWith((ref) => Future.error(Exception('Failed to load reviews'))),
        ],
        child: MaterialApp(
          home: SalonProfileScreen(salon: testSalon),
          navigatorObservers: [mockNavigatorObserver],
        ),
      ));
      await tester.pumpAndSettle();
      
      final errorFinder = find.text('Error: Exception: Failed to load reviews');
      await tester.dragUntilVisible(errorFinder, find.byType(CustomScrollView), const Offset(0, -100));
      expect(errorFinder, findsOneWidget);
    });
  });
}