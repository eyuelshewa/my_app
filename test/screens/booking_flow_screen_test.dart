import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/models/salon.dart';
import 'package:my_app/models/service.dart';
import 'package:my_app/models/stylist.dart';
import 'package:my_app/models/profile.dart';
import 'package:my_app/providers/repository_providers.dart';
import 'package:my_app/repositories/salon_repository.dart';
import 'package:my_app/screens/booking_flow_screen.dart';
import 'package:my_app/exception/exceptions.dart';
import 'package:my_app/screens/home_screen.dart'; // Import HomeScreen for type checking in navigation
import '../test_helpers.dart';

// Mocks
class MockSalonRepository extends Mock implements SalonRepository {}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

void main() {
  group('BookingFlowScreen', () {
    late MockSalonRepository mockSalonRepository;
    late MockNavigatorObserver mockNavigatorObserver;

    setUpAll(() {
      // Register fallback values for any complex types used by mocktail
      registerFallbackValue(DateTime.now());
      registerFallbackValue(<Map<String, dynamic>>[]);
      registerFallbackValue(
        Salon(id: 1, name: 'Test Salon'),
      ); // Example fallback
      registerTestHelpers(); // Call this to register FakeRoute for NavigatorObserver
    });

    setUp(() {
      mockSalonRepository = MockSalonRepository();
      mockNavigatorObserver = MockNavigatorObserver();
    });

    Widget createBookingFlowScreen({
      required Salon salon,
      required List<Service> selectedServices,
      required Map<int, Stylist?> selectedStylists,
    }) {
      return ProviderScope(
        overrides: [
          salonRepositoryProvider.overrideWithValue(mockSalonRepository),
        ],
        child: MaterialApp(
          home: BookingFlowScreen(
            salon: salon,
            selectedServices: selectedServices,
            selectedStylists: selectedStylists,
          ),
          navigatorObservers: [mockNavigatorObserver],
        ),
      );
    }

    testWidgets('renders initial state correctly with given data', (
      tester,
    ) async {
      final mockSalon = Salon(id: 1, name: 'Glamour Salon');
      final mockService = Service(
        id: 101,
        name: 'Manicure',
        price: 30.0,
        durationMinutes: 60,
      );
      final mockStylistProfile = Profile(
        id: 'st1_profile',
        fullName: 'Emily White',
      );
      final mockStylist = Stylist(
        id: 1,
        profileId: 'st1_profile',
        profile: mockStylistProfile,
      );

      await tester.pumpWidget(
        createBookingFlowScreen(
          salon: mockSalon,
          selectedServices: [mockService],
          selectedStylists: {101: mockStylist},
        ),
      );

      expect(find.text('Confirm Booking'), findsOneWidget);
      expect(
        find.text('Glamour Salon'),
        findsNothing,
      ); // Salon name is not directly on screen title
      expect(find.text('Manicure'), findsOneWidget);
      expect(find.text('Emily White'), findsOneWidget);
      expect(
        find.text('\$30.00'),
        findsNWidgets(2),
      ); // Subtotal and total should be 30.00 if booking fee is 0.00
      expect(find.text('\$2.50'), findsOneWidget); // Booking Fee
      expect(find.text('Pay with Chapa & Confirm'), findsOneWidget);
      expect(find.text('Please select date and time'), findsNothing);
    });

    testWidgets('shows snackbar if date/time not selected on confirm booking', (
      tester,
    ) async {
      final mockSalon = Salon(id: 1, name: 'Glamour Salon');
      final mockService = Service(
        id: 101,
        name: 'Manicure',
        price: 30.0,
        durationMinutes: 60,
      );

      await tester.pumpWidget(
        createBookingFlowScreen(
          salon: mockSalon,
          selectedServices: [mockService],
          selectedStylists: {},
        ),
      );

      await tester.tap(find.text('Pay with Chapa & Confirm'));
      await tester.pump(); // Start the animation for the SnackBar
      await tester.pump(
        const Duration(seconds: 2),
      ); // Wait for the SnackBar to appear and disappear

      expect(find.text('Please select date and time'), findsOneWidget);
      verifyNever(
        () => mockSalonRepository.createBooking(
          salonId: any(named: 'salonId'),
          appointmentTime: any(named: 'appointmentTime'),
          totalPrice: any(named: 'totalPrice'),
          selectedServices: any(named: 'selectedServices'),
          promoCode: any(named: 'promoCode'),
        ),
      );
    });

    testWidgets('successfully creates booking and navigates to home', (
      tester,
    ) async {
      final mockSalon = Salon(id: 1, name: 'Glamour Salon');
      final mockService = Service(
        id: 101,
        name: 'Manicure',
        price: 30.0,
        durationMinutes: 60,
      );

      when(
        () => mockSalonRepository.createBooking(
          salonId: any(named: 'salonId'),
          appointmentTime: any(named: 'appointmentTime'),
          totalPrice: any(named: 'totalPrice'),
          selectedServices: any(named: 'selectedServices'),
          promoCode: any(named: 'promoCode'),
        ),
      ).thenAnswer(
        (_) async => Future.delayed(const Duration(milliseconds: 100)),
      );

      await tester.pumpWidget(
        createBookingFlowScreen(
          salon: mockSalon,
          selectedServices: [mockService],
          selectedStylists: {},
        ),
      );

      // Simulate date selection
      await tester.tap(find.text('Select Date'));
      await tester.pumpAndSettle(); // Wait for the date picker dialog to appear

      // Select today's date (default in date picker) and tap OK
      // The default initialDate in showDatePicker is DateTime.now(), so tapping OK confirms it.
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle(); // Wait for the date picker dialog to close

      // Simulate time selection
      await tester.tap(find.text('Select Time'));
      await tester.pumpAndSettle(); // Wait for the time picker dialog to appear

      // Tap OK to confirm the default time selection
      await tester.tap(
        find.text('OK'),
      ); // Assuming the default time is acceptable
      await tester.pumpAndSettle(); // Wait for the time picker dialog to close

      await tester.tap(find.text('Pay with Chapa & Confirm'));
      await tester
          .pump(); // Start submission animation (CircularProgressIndicator)

      // Verify CircularProgressIndicator is shown
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pumpAndSettle(); // Wait for Future and dialog to appear

      // Expect booking confirmed dialog
      expect(find.text('Booking Confirmed!'), findsOneWidget);
      expect(
        find.text('Your appointment has been successfully scheduled.'),
        findsOneWidget,
      );

      await tester.tap(find.text('Back to Home'));
      await tester.pumpAndSettle(); // Dismiss dialog and navigate

      verify(
        () => mockSalonRepository.createBooking(
          salonId: 1,
          appointmentTime: any(
            named: 'appointmentTime',
          ), // Can't precisely match DateTime.now()
          totalPrice: 32.50, // 30.00 (service) + 2.50 (fee)
          selectedServices: [
            {'service_id': 101, 'stylist_id': null, 'price': 30.0},
          ],
          promoCode: null,
        ),
      ).called(1);

      // Verify navigation to HomeScreen
      verify(() => mockNavigatorObserver.didPush(any(), any()));
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.byType(BookingFlowScreen), findsNothing);
    });

    testWidgets('shows snackbar on booking creation error', (tester) async {
      final mockSalon = Salon(id: 1, name: 'Glamour Salon');
      final mockService = Service(
        id: 101,
        name: 'Manicure',
        price: 30.0,
        durationMinutes: 60,
      );

      when(
        () => mockSalonRepository.createBooking(
          salonId: any(named: 'salonId'),
          appointmentTime: any(named: 'appointmentTime'),
          totalPrice: any(named: 'totalPrice'),
          selectedServices: any(named: 'selectedServices'),
          promoCode: any(named: 'promoCode'),
        ),
      ).thenAnswer(
        (_) async => Future.delayed(
          const Duration(milliseconds: 100),
        ).then((_) => throw BookingException('Booking failed unexpectedly')),
      );

      await tester.pumpWidget(
        createBookingFlowScreen(
          salon: mockSalon,
          selectedServices: [mockService],
          selectedStylists: {},
        ),
      );

      // Simulate date selection
      await tester.tap(find.text('Select Date'));
      await tester.pumpAndSettle(); // Wait for the date picker dialog to appear

      // Select today's date (default in date picker) and tap OK
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      // Simulate time selection
      await tester.tap(find.text('Select Time'));
      await tester.pumpAndSettle(); // Wait for the time picker dialog to appear

      // Tap OK to confirm the default time selection
      await tester.tap(
        find.text('OK'),
      ); // Assuming the default time is acceptable
      await tester.pumpAndSettle(); // Wait for the time picker dialog to close

      await tester.tap(find.text('Pay with Chapa & Confirm'));
      await tester.pump();
      await tester.pump(
        const Duration(seconds: 2),
      ); // Wait for snackbar to appear
      expect(
        find.text('Error: BookingException: Booking failed unexpectedly'),
        findsOneWidget,
      );
      expect(
        find.byType(CircularProgressIndicator),
        findsNothing,
      ); // Should hide on error
      expect(
        find.byType(BookingFlowScreen),
        findsOneWidget,
      ); // Should stay on screen
    });
  });
}
