import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/booking_service.dart';
import 'package:my_app/models/service.dart';
import 'package:my_app/models/stylist.dart';
import 'package:my_app/models/profile.dart'; // Import Profile

void main() {
  group('BookingService Tests', () {
    test('BookingService can be instantiated', () {
      final bookingService = BookingService(
        id: 1,
        bookingId: 101,
        serviceId: 201,
        price: 30.0,
      );
      expect(bookingService, isA<BookingService>());
      expect(bookingService.id, 1);
      expect(bookingService.bookingId, 101);
      expect(bookingService.serviceId, 201);
      expect(bookingService.price, 30.0);
    });

    test('BookingService.fromJson creates a valid object', () {
      final json = {
        'id': 2,
        'booking_id': 102,
        'service_id': 202,
        'stylist_id': 301,
        'price': 45.0,
        'service': {
          'id': 202,
          'category_id': 1,
          'name': 'Haircut',
          'description': 'A nice haircut',
          'price': 45.0,
          'duration_minutes': 60,
          'image_url': 'haircut.jpg',
        },
        'stylist': {
          'id': 301,
          'profile_id': 'stylist_profile_301', // Add profile_id
          'salon_id': 1,
          'bio': 'Experienced stylist',
          'rating': 4.8,
          'profile': { // Add nested profile
            'id': 'stylist_profile_301',
            'full_name': 'John Doe',
          },
        },
      };

      final bookingService = BookingService.fromJson(json);

      expect(bookingService.id, 2);
      expect(bookingService.bookingId, 102);
      expect(bookingService.serviceId, 202);
      expect(bookingService.stylistId, 301);
      expect(bookingService.price, 45.0);
      expect(bookingService.service, isA<Service>());
      expect(bookingService.service!.name, 'Haircut');
      expect(bookingService.stylist, isA<Stylist>());
      expect(bookingService.stylist!.profile!.fullName, 'John Doe'); // Access fullName
    });

    test('BookingService.toJson converts a valid object to JSON', () {
      final bookingService = BookingService(
        id: 3,
        bookingId: 103,
        serviceId: 203,
        price: 60.0,
        service: Service(
          id: 203,
          categoryId: 2,
          name: 'Coloring',
          description: 'Hair coloring service',
          price: 60.0,
          durationMinutes: 90,
          imageUrl: 'coloring.jpg',
        ),
        stylist: Stylist(
          id: 302,
          profileId: 'stylist_profile_302', // Add profile_id
          salonId: 1,
          bio: 'Creative stylist',
          rating: 4.9,
          profile: Profile( // Add nested profile
            id: 'stylist_profile_302',
            fullName: 'Jane Smith',
          ),
        ),
      );

      final json = bookingService.toJson();

      expect(json['id'], 3);
      expect(json['booking_id'], 103);
      expect(json['service_id'], 203);
      expect(json['price'], 60.0);
      expect(json['service'], isA<Map<String, dynamic>>());
      expect(json['service']['name'], 'Coloring');
      expect(json['stylist'], isA<Map<String, dynamic>>());
      expect(json['stylist']['profile']['full_name'], 'Jane Smith'); // Access fullName in toJson
    });
  });
}