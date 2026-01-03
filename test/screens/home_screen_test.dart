import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/models/salon.dart';
import 'package:my_app/models/category.dart';
import 'package:my_app/providers/salon_providers.dart';
import 'package:my_app/screens/home_screen.dart';
import 'package:my_app/screens/profile_screen.dart';
import 'package:my_app/screens/salon_profile_screen.dart';
import '../test_helpers.dart';

// Mocks
class MockSalonSearchQueryNotifier extends Mock implements SalonSearchQuery {}
class MockCategoryFilterNotifier extends Mock implements CategoryFilter {}
class MockNavigatorObserver extends Mock implements NavigatorObserver {}

void main() {
  group('HomeScreen', () {
    late MockSalonSearchQueryNotifier mockSalonSearchQueryNotifier;
    late MockCategoryFilterNotifier mockCategoryFilterNotifier;
    late MockNavigatorObserver mockNavigatorObserver;

    final testSalons = [
      Salon(id: 1, name: 'Salon A', address: '123 Main St', rating: 4.5, imageUrl: 'http://example.com/salonA.jpg'),
      Salon(id: 2, name: 'Salon B', address: '456 Oak Ave', rating: 3.8),
    ];

    final testCategories = [
      Category(id: 101, name: 'Hair', imageUrl: 'http://example.com/hair.jpg'),
      Category(id: 102, name: 'Nails'),
    ];

    setUpAll(() {
      registerTestHelpers();
    });

    setUp(() {
      mockSalonSearchQueryNotifier = MockSalonSearchQueryNotifier();
      mockCategoryFilterNotifier = MockCategoryFilterNotifier();
      mockNavigatorObserver = MockNavigatorObserver();

      // Default stubbing for notifiers
      when(() => mockSalonSearchQueryNotifier.build()).thenReturn('');
      when(() => mockCategoryFilterNotifier.build()).thenReturn(null);
      when(() => mockSalonSearchQueryNotifier.state).thenReturn('');
      when(() => mockCategoryFilterNotifier.state).thenReturn(null);
      when(() => mockSalonSearchQueryNotifier.setQuery(any())).thenAnswer((_) {});
      when(() => mockCategoryFilterNotifier.setCategory(any())).thenAnswer((_) {});
    });

    Widget createHomeScreen() {
      return ProviderScope(
        overrides: [
          salonsProvider.overrideWith((ref) => Future.value(testSalons)),
          categoriesProvider.overrideWith((ref) => Future.value(testCategories)),
          // We don't override notifiers to use real ones
        ],
        child: MaterialApp(
          home: const HomeScreen(),
          navigatorObservers: [mockNavigatorObserver],
        ),
      );
    }

    testWidgets('renders app bar, search field, categories, and salons', (tester) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle(); // Wait for FutureProviders to resolve

      expect(find.text('Salon Booking'), findsOneWidget);
      expect(find.byIcon(Icons.person), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Hair'), findsOneWidget);
      expect(find.text('Nails'), findsOneWidget);
      expect(find.text('Nearby Salons'), findsOneWidget);
      expect(find.text('Salon A'), findsOneWidget);
      expect(find.text('Salon B'), findsOneWidget);
      expect(find.text('123 Main St'), findsOneWidget);
      expect(find.text('4.5'), findsOneWidget);
    });

    testWidgets('taps profile icon navigates to ProfileScreen', (tester) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.person));
      await tester.pumpAndSettle();

      verify(() => mockNavigatorObserver.didPush(any(that: isRoute<ProfileScreen>()), any()));
      expect(find.byType(ProfileScreen), findsOneWidget);
    });

    testWidgets('typing in search field updates salonSearchQueryProvider', (tester) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'new search query');
      await tester.pump();

      final container = ProviderScope.containerOf(tester.element(find.byType(HomeScreen)));
      expect(container.read(salonSearchQueryProvider), 'new search query');
    });

    testWidgets('tapping category filter updates categoryFilterProvider', (tester) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Hair'));
      await tester.pump();

      final container = ProviderScope.containerOf(tester.element(find.byType(HomeScreen)));
      expect(container.read(categoryFilterProvider), 101);
      
      // Tap again to unselect
      await tester.tap(find.text('Hair'));
      await tester.pump();
      expect(container.read(categoryFilterProvider), isNull);
    });


    testWidgets('tapping on a salon card navigates to SalonProfileScreen', (tester) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Salon A'));
      await tester.pumpAndSettle();

      verify(() => mockNavigatorObserver.didPush(any(that: isRoute<SalonProfileScreen>()), any()));
      expect(find.byType(SalonProfileScreen), findsOneWidget);
    });

    testWidgets('renders loading indicator for salons', (tester) async {
      await tester.pumpWidget(ProviderScope(
        overrides: [
          salonsProvider.overrideWith((ref) => Future.delayed(const Duration(seconds: 1), () => testSalons)),
          categoriesProvider.overrideWith((ref) => Future.value(testCategories)),
        ],
        child: MaterialApp(
          home: const HomeScreen(),
          navigatorObservers: [mockNavigatorObserver],
        ),
      ));
      expect(find.byType(CircularProgressIndicator), findsNWidgets(2)); // One for categories, one for salons
    });

    testWidgets('renders error message for salons', (tester) async {
      await tester.pumpWidget(ProviderScope(
        overrides: [
          salonsProvider.overrideWith((ref) => Future.error(Exception('Failed to load salons'))),
          categoriesProvider.overrideWith((ref) => Future.value(testCategories)),
        ],
        child: MaterialApp(
          home: const HomeScreen(),
          navigatorObservers: [mockNavigatorObserver],
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.text('Error: Exception: Failed to load salons'), findsOneWidget);
    });

    testWidgets('renders error message for categories', (tester) async {
      await tester.pumpWidget(ProviderScope(
        overrides: [
          salonsProvider.overrideWith((ref) => Future.value(testSalons)),
          categoriesProvider.overrideWith((ref) => Future.error(Exception('Failed to load categories'))),
        ],
        child: MaterialApp(
          home: const HomeScreen(),
          navigatorObservers: [mockNavigatorObserver],
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.text('Error: Exception: Failed to load categories'), findsOneWidget);
    });
  });
}