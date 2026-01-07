import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthException;
import 'package:my_app/models/booking.dart';
import 'package:my_app/models/salon.dart';
import 'package:my_app/providers/auth_providers.dart';
import 'package:my_app/providers/repository_providers.dart';
import 'package:my_app/providers/salon_providers.dart';
import 'package:my_app/repositories/auth_repository.dart';
import 'package:my_app/repositories/salon_repository.dart';
import 'package:my_app/screens/booking_detail_screen.dart';
import 'package:my_app/screens/profile_screen.dart';
import 'package:my_app/exception/exceptions.dart';
import '../test_helpers.dart';

// Mocks
class MockAuthRepository extends Mock implements AuthRepository {}

class MockSalonRepository extends Mock implements SalonRepository {}

class MockUser extends Mock implements User {}

class MockAuthResponse extends Mock implements AuthResponse {}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

void main() {
  group('ProfileScreen', () {
    late MockAuthRepository mockAuthRepository;
    late MockSalonRepository mockSalonRepository;
    late MockUser mockUser;
    late MockNavigatorObserver mockNavigatorObserver;

    setUpAll(() {
      // Register fallback for AuthResponse
      registerFallbackValue(AuthResponse(session: null, user: null));
      registerTestHelpers();
    });

    setUp(() {
      mockAuthRepository = MockAuthRepository();
      mockSalonRepository = MockSalonRepository();
      mockUser = MockUser();
      mockNavigatorObserver = MockNavigatorObserver();

      // Default mock for user email
      when(() => mockUser.email).thenReturn('test@example.com');
    });

    Widget createProfileScreen({
      User? currentUser,
      List<Booking>? bookings,
      bool authError = false,
      Key? key,
    }) {
      return ProviderScope(
        key: key,
        overrides: [
          currentUserProvider.overrideWith((ref) => currentUser),
          myBookingsProvider.overrideWith(
            (ref) => Future.value(bookings ?? []),
          ),
          authRepositoryProvider.overrideWithValue(mockAuthRepository),
          salonRepositoryProvider.overrideWithValue(
            mockSalonRepository,
          ), // Needed for BookingDetailScreen navigation
        ],
        child: MaterialApp(
          home: const ProfileScreen(),
          navigatorObservers: [mockNavigatorObserver],
        ),
      );
    }

    group('Logged Out State (LoginScreen)', () {
      testWidgets('renders LoginScreen when no user is logged in', (
        tester,
      ) async {
        await tester.pumpWidget(createProfileScreen(currentUser: null));
        expect(find.byType(LoginScreen), findsOneWidget);
        expect(find.text('Sign In'), findsOneWidget);
        expect(find.text('Sign Up'), findsOneWidget);
      });

      testWidgets('tapping Sign In opens dialog and calls signIn', (
        tester,
      ) async {
        when(
          () => mockAuthRepository.signIn(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => MockAuthResponse());

        await tester.pumpWidget(createProfileScreen(currentUser: null));
        await tester.tap(find.text('Sign In'));
        await tester.pumpAndSettle(); // Pump to show dialog

        expect(
          find.text('Sign In'),
          findsNWidgets(3),
        ); // Button, dialog title, and dialog button
        await tester.enterText(
          find.widgetWithText(TextField, 'Email'),
          'test@example.com',
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Password'),
          'password123',
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.byType(ElevatedButton),
          ),
        );
        await tester.pumpAndSettle(); // Pump to dismiss dialog

        verify(
          () => mockAuthRepository.signIn(
            email: 'test@example.com',
            password: 'password123',
          ),
        ).called(1);
        // After successful login, re-pump with user to verify it shows ProfileScreen
        await tester.pumpWidget(
          createProfileScreen(currentUser: mockUser, key: UniqueKey()),
        );
        await tester.pumpAndSettle();
        expect(
          find.text('My Profile'),
          findsOneWidget,
        ); // Assuming successful login moves to ProfileScreen
      });

      testWidgets('tapping Sign Up opens dialog and calls signUp', (
        tester,
      ) async {
        when(
          () => mockAuthRepository.signUp(
            email: any(named: 'email'),
            password: any(named: 'password'),
            fullName: any(named: 'fullName'),
          ),
        ).thenAnswer((_) async => MockAuthResponse());

        await tester.pumpWidget(createProfileScreen(currentUser: null));
        await tester.tap(find.text('Sign Up'));
        await tester.pumpAndSettle(); // Pump to show dialog

        expect(
          find.text('Sign Up'),
          findsNWidgets(3),
        ); // Button, dialog title, and dialog button
        await tester.enterText(
          find.widgetWithText(TextField, 'Full Name'),
          'Test User',
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Email'),
          'new@example.com',
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Password'),
          'newpassword',
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.byType(ElevatedButton),
          ),
        );
        await tester.pumpAndSettle(); // Pump to dismiss dialog

        verify(
          () => mockAuthRepository.signUp(
            email: 'new@example.com',
            password: 'newpassword',
            fullName: 'Test User',
          ),
        ).called(1);
        // After successful signup, re-pump with user to verify it shows ProfileScreen
        await tester.pumpWidget(
          createProfileScreen(currentUser: mockUser, key: UniqueKey()),
        );
        await tester.pumpAndSettle();
        expect(find.text('My Profile'), findsOneWidget);
      });

      testWidgets('shows snackbar on login error', (tester) async {
        when(
          () => mockAuthRepository.signIn(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenThrow(AuthException('Invalid credentials'));

        await tester.pumpWidget(createProfileScreen(currentUser: null));
        await tester.tap(find.text('Sign In'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.widgetWithText(TextField, 'Email'),
          'wrong@example.com',
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Password'),
          'wrongpass',
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.byType(ElevatedButton),
          ),
        );
        await tester.pump(); // Pump to dismiss dialog
        await tester.pump(const Duration(seconds: 2)); // Pump to show snackbar

        expect(find.text('AuthException: Invalid credentials'), findsOneWidget);
        expect(
          find.byType(LoginScreen),
          findsOneWidget,
        ); // Should stay on login screen
      });
    });

    group('Logged In State (ProfileScreen)', () {
      final mockBooking = Booking(
        id: 1,
        customerId: 'user123',
        salonId: 1,
        appointmentTime: DateTime.now(),
        totalPrice: 50.0,
        salon: Salon(id: 1, name: 'My Salon'),
      );

      testWidgets('renders user info and bookings', (tester) async {
        when(
          () => mockUser.id,
        ).thenReturn('user123'); // Ensure currentUser has an ID for bookings
        await tester.pumpWidget(
          createProfileScreen(currentUser: mockUser, bookings: [mockBooking]),
        );
        await tester.pumpAndSettle(); // Wait for FutureProviders to resolve

        expect(find.text('My Profile'), findsOneWidget);
        expect(find.text('test@example.com'), findsOneWidget);
        expect(
          find.text('Loyalty Points: 450'),
          findsOneWidget,
        ); // Hardcoded in widget
        expect(find.text('My Bookings'), findsOneWidget);
        expect(find.text('My Salon'), findsOneWidget);
        expect(
          find.byType(ListTile),
          findsNWidgets(3 + 1),
        ); // 3 setting tiles + 1 booking tile
      });

      testWidgets('tapping on booking navigates to BookingDetailScreen', (
        tester,
      ) async {
        when(() => mockUser.id).thenReturn('user123');
        await tester.pumpWidget(
          createProfileScreen(currentUser: mockUser, bookings: [mockBooking]),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('My Salon'));
        await tester.pumpAndSettle();

        verify(
          () => mockNavigatorObserver.didPush(
            any(that: isRoute<BookingDetailScreen>()),
            any(),
          ),
        );
        expect(find.byType(BookingDetailScreen), findsOneWidget);
      });

      testWidgets('tapping Logout calls signOut', (tester) async {
        when(
          () => mockAuthRepository.signOut(),
        ).thenAnswer((_) async => Future.value());
        when(() => mockUser.id).thenReturn('user123');

        await tester.pumpWidget(
          createProfileScreen(currentUser: mockUser, bookings: [mockBooking]),
        );
        await tester.pumpAndSettle();

        final logoutFinder = find.text('Logout');
        await tester.dragUntilVisible(
          logoutFinder,
          find.byType(SingleChildScrollView),
          const Offset(0, -100),
        );
        await tester.tap(logoutFinder);
        await tester.pump();

        verify(() => mockAuthRepository.signOut()).called(1);

        // After logout, re-pump with null user to verify it shows LoginScreen
        // Use a UniqueKey to ensure the widget tree is replaced
        await tester.pumpWidget(
          createProfileScreen(currentUser: null, key: UniqueKey()),
        );
        await tester.pumpAndSettle();
        expect(find.byType(LoginScreen), findsOneWidget);
      });

      testWidgets('shows snackbar on logout error', (tester) async {
        when(
          () => mockAuthRepository.signOut(),
        ).thenThrow(AuthException('Logout failed'));
        when(() => mockUser.id).thenReturn('user123');

        await tester.pumpWidget(
          createProfileScreen(currentUser: mockUser, bookings: [mockBooking]),
        );
        await tester.pumpAndSettle();

        final logoutFinder = find.text('Logout');
        await tester.dragUntilVisible(
          logoutFinder,
          find.byType(SingleChildScrollView),
          const Offset(0, -100),
        );
        await tester.tap(logoutFinder);
        await tester.pump();
        await tester.pump(const Duration(seconds: 2));

        expect(find.text('AuthException: Logout failed'), findsOneWidget);
        expect(
          find.byType(ProfileScreen),
          findsOneWidget,
        ); // Should stay on profile screen
      });
    });
  });
}
