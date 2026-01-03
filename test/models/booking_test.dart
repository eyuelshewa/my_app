import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/booking.dart';
import 'package:my_app/models/salon.dart';
import 'package:my_app/models/booking_service.dart';
import 'package:my_app/models/service.dart'; // Import Service

void main() {
  group('Booking Tests', () {
    test('Booking can be instantiated', () {
      final booking = Booking(
        id: 1,
        customerId: 'customer123',
        salonId: 101,
        appointmentTime: DateTime.now(),
        totalPrice: 50.0,
      );
      expect(booking, isA<Booking>());
      expect(booking.id, 1);
      expect(booking.customerId, 'customer123');
      expect(booking.salonId, 101);
      expect(booking.totalPrice, 50.0);
      expect(booking.status, 'pending'); // Default value
      expect(booking.bookingFee, 0.0); // Default value
      expect(booking.services, isEmpty); // Default value
    });

    test('Booking.fromJson creates a valid object', () {
      final json = {
        'id': 2,
        'customer_id': 'customer456',
        'salon_id': 102,
        'appointment_time': '2026-01-03T10:00:00.000Z',
        'status': 'confirmed',
        'total_price': 75.50,
        'booking_fee': 5.0,
        'promo_code': 'WINTER20',
        'notes': 'Haircut and styling',
        'salon': {
          'id': 102,
          'name': 'Test Salon',
          'address': '123 Test St',
          'description': 'A test salon',
          'rating': 4.5,
          'latitude': 0.0,
          'longitude': 0.0,
          'image_url': 'test.jpg'
        },
        'services': [
          {
            'id': 1,
            'booking_id': 2, // Added missing booking_id
            'service_id': 1,
            'price': 25.0,
            'service': { // Nested service
              'id': 1,
              'name': 'Haircut',
              'description': 'Standard haircut',
              'price': 25.0,
              'duration_minutes': 30,
              'image_url': 'haircut.jpg',
              'category_id': 1
            }
          }
        ],
      };

      final booking = Booking.fromJson(json);

      expect(booking.id, 2);
      expect(booking.customerId, 'customer456');
      expect(booking.salonId, 102);
      expect(booking.appointmentTime, DateTime.parse('2026-01-03T10:00:00.000Z'));
      expect(booking.status, 'confirmed');
      expect(booking.totalPrice, 75.50);
      expect(booking.bookingFee, 5.0);
      expect(booking.promoCode, 'WINTER20');
      expect(booking.notes, 'Haircut and styling');
      expect(booking.salon, isA<Salon>());
      expect(booking.salon!.name, 'Test Salon');
      expect(booking.services, isNotEmpty);
      expect(booking.services.first, isA<BookingService>());
      expect(booking.services.first.service!.name, 'Haircut'); // Corrected access
    });

    test('Booking.toJson converts a valid object to JSON', () {
      final booking = Booking(
        id: 3,
        customerId: 'customer789',
        salonId: 103,
        appointmentTime: DateTime.parse('2026-01-04T11:00:00.000Z'),
        status: 'completed',
        totalPrice: 100.0,
        bookingFee: 10.0,
        promoCode: null,
        notes: null,
        salon: Salon(
          id: 103,
          name: 'Another Salon',
          address: '456 Another Rd',
          description: 'Another test salon',
          rating: 4.0,
          latitude: 0.0,
          longitude: 0.0,
          imageUrl: 'another.jpg'
        ),
        services: [
          BookingService(
            id: 2,
            bookingId: 3, // Added missing booking_id
            serviceId: 2,
            price: 30.0,
            service: Service( // Nested service
              id: 2,
              name: 'Manicure',
              description: 'Standard manicure',
              price: 30.0,
              durationMinutes: 45,
              imageUrl: 'manicure.jpg',
              categoryId: 2
            )
          )
        ],
      );

      final json = booking.toJson();

      expect(json['id'], 3);
      expect(json['customer_id'], 'customer789');
      expect(json['salon_id'], 103);
      expect(json['appointment_time'], '2026-01-04T11:00:00.000Z');
      expect(json['status'], 'completed');
      expect(json['total_price'], 100.0);
      expect(json['booking_fee'], 10.0);
      expect(json['promo_code'], isNull);
      expect(json['notes'], isNull);
      expect(json['salon'], isA<Map<String, dynamic>>());
      expect(json['salon']['name'], 'Another Salon');
      expect(json['services'], isA<List<dynamic>>());
      expect(json['services'].first['service']['name'], 'Manicure'); // Corrected access
    });
  });
}