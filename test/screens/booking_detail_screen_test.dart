import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/models/booking.dart';
import 'package:my_app/models/salon.dart';
import 'package:my_app/models/booking_service.dart';
import 'package:my_app/models/service.dart';
import 'package:my_app/models/profile.dart';
import 'package:my_app/models/stylist.dart';
import 'package:my_app/providers/repository_providers.dart';

import 'package:my_app/repositories/salon_repository.dart';
import 'package:my_app/screens/booking_detail_screen.dart';
import 'package:my_app/exception/exceptions.dart'; // For potential exceptions

// Mocks
class MockSalonRepository extends Mock implements SalonRepository {}

void main() {
  group('BookingDetailScreen', () {
    late MockSalonRepository mockSalonRepository;

    setUp(() {
      mockSalonRepository = MockSalonRepository();
      // Register fallback for Booking if needed in complex scenarios
      registerFallbackValue(
        Booking(
          id: 1,
          customerId: 'customer1',
          salonId: 1,
          appointmentTime: DateTime.now(),
          totalPrice: 0.0,
        ),
      );
    });

    Widget createBookingDetailScreen({required Booking booking}) {
      return ProviderScope(
        overrides: [
          salonRepositoryProvider.overrideWithValue(mockSalonRepository),
        ],
        child: MaterialApp(home: BookingDetailScreen(booking: booking)),
      );
    }

    testWidgets('renders booking details correctly for pending booking', (
      tester,
    ) async {
      final mockSalon = Salon(id: 1, name: 'Test Salon');
      final mockService = Service(
        id: 1,
        name: 'Haircut',
        price: 25.0,
        durationMinutes: 30,
      );
      final mockStylistProfile = Profile(
        id: 's1_profile',
        fullName: 'John Doe',
      );
      final mockStylist = Stylist(
        id: 1,
        profileId: 's1_profile',
        profile: mockStylistProfile,
      );
      final mockBookingService = BookingService(
        id: 1,
        bookingId: 1,
        serviceId: 1,
        price: 25.0,
        service: mockService,
        stylist: mockStylist,
      );

      final booking = Booking(
        id: 1,
        customerId: 'user1',
        salonId: 1,
        appointmentTime: DateTime.now().add(const Duration(days: 1)),
        totalPrice: 25.0,
        status: 'pending',
        salon: mockSalon,
        services: [mockBookingService],
      );

      await tester.pumpWidget(createBookingDetailScreen(booking: booking));

      expect(find.text('Test Salon'), findsOneWidget);
      expect(find.text('Status: PENDING'), findsOneWidget);
      expect(find.text('Haircut'), findsOneWidget);
      expect(find.text('John Doe'), findsOneWidget);
      expect(
        find.text('\$25.00'),
        findsNWidgets(2),
      ); // Service price and total paid
      expect(find.text('Reschedule'), findsOneWidget);
      expect(find.text('Cancel Booking'), findsOneWidget);
      expect(find.text('Rate & Review'), findsNothing);
    });

    testWidgets('renders booking details correctly for completed booking', (
      tester,
    ) async {
      final booking = Booking(
        id: 2,
        customerId: 'user1',
        salonId: 1,
        appointmentTime: DateTime.now().subtract(const Duration(days: 1)),
        totalPrice: 50.0,
        status: 'completed',
        salon: Salon(id: 1, name: 'Another Salon'),
        services: [],
      );

      await tester.pumpWidget(createBookingDetailScreen(booking: booking));

      expect(find.text('Another Salon'), findsOneWidget);
      expect(find.text('Status: COMPLETED'), findsOneWidget);
      expect(find.text('Reschedule'), findsNothing);
      expect(find.text('Cancel Booking'), findsNothing);
      expect(find.text('Rate & Review'), findsOneWidget);
    });

    testWidgets(
      'cancel booking flow shows dialog and calls repository on confirmation',
      (tester) async {
        final booking = Booking(
          id: 3,
          customerId: 'user1',
          salonId: 1,
          appointmentTime: DateTime.now().add(const Duration(days: 1)),
          totalPrice: 30.0,
          status: 'pending',
          salon: Salon(id: 1, name: 'Yet Another Salon'),
          services: [],
        );

        when(
          () => mockSalonRepository.cancelBooking(3),
        ).thenAnswer((_) async => Future.value());
        when(() => mockSalonRepository.getMyBookings()).thenAnswer(
          (_) async => Future.value([]),
        ); // For invalidating provider

        await tester.pumpWidget(createBookingDetailScreen(booking: booking));

        await tester.tap(find.text('Cancel Booking'));
        await tester.pumpAndSettle(); // Pump to show the dialog

        expect(find.text('Cancel Booking?'), findsOneWidget);
        expect(
          find.text(
            'A cancellation fee of \$5.00 may apply if cancelled within 24 hours of the appointment.',
          ),
          findsOneWidget,
        );

        await tester.tap(find.text('Yes, Cancel'));
        await tester
            .pumpAndSettle(); // Pump to dismiss dialog and process Future

        verify(() => mockSalonRepository.cancelBooking(3)).called(1);
        // Verify that the screen is popped after cancellation
        expect(find.byType(BookingDetailScreen), findsNothing);
      },
    );

    testWidgets('cancel booking shows snackbar on error', (tester) async {
      final booking = Booking(
        id: 4,
        customerId: 'user1',
        salonId: 1,
        appointmentTime: DateTime.now().add(const Duration(days: 1)),
        totalPrice: 40.0,
        status: 'pending',
        salon: Salon(id: 1, name: 'Error Salon'),
        services: [],
      );

      when(
        () => mockSalonRepository.cancelBooking(4),
      ).thenThrow(BookingException('Failed to cancel'));
      when(
        () => mockSalonRepository.getMyBookings(),
      ).thenAnswer((_) async => Future.value([]));

      await tester.pumpWidget(createBookingDetailScreen(booking: booking));

      await tester.tap(find.text('Cancel Booking'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Yes, Cancel'));
      await tester.pump(); // Pump to show SnackBar

      expect(find.text('Failed to cancel'), findsOneWidget);
      verify(() => mockSalonRepository.cancelBooking(4)).called(1);
      // Screen should not be popped on error
      expect(find.byType(BookingDetailScreen), findsOneWidget);
    });
  });
}
