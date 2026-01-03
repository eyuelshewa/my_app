import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/service.dart';
import 'package:my_app/screens/booking_screen.dart';

void main() {
  group('BookingScreen', () {
    testWidgets('renders service details correctly', (tester) async {
      final service = Service(
        id: 1,
        name: 'Haircut',
        price: 25.0,
        durationMinutes: 30,
      );

      await tester.pumpWidget(MaterialApp(
        home: BookingScreen(service: service),
      ));

      expect(find.text('Book Haircut'), findsOneWidget);
      expect(find.text('Service: Haircut'), findsOneWidget);
      expect(find.text('Duration: 30 minutes'), findsOneWidget);
      expect(find.text('Price: \$25.00'), findsOneWidget);
      expect(find.text('Book Now'), findsOneWidget);
    });

    testWidgets('renders with different service details', (tester) async {
      final service = Service(
        id: 2,
        name: 'Manicure',
        price: 40.50,
        durationMinutes: 60,
      );

      await tester.pumpWidget(MaterialApp(
        home: BookingScreen(service: service),
      ));

      expect(find.text('Book Manicure'), findsOneWidget);
      expect(find.text('Service: Manicure'), findsOneWidget);
      expect(find.text('Duration: 60 minutes'), findsOneWidget);
      expect(find.text('Price: \$40.50'), findsOneWidget);
    });
  });
}