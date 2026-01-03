import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/review.dart';
import 'package:my_app/models/profile.dart';

void main() {
  group('Review Tests', () {
    test('Review can be instantiated', () {
      final review = Review(
        id: 1,
        bookingId: 101,
        customerId: 'customer1',
        salonId: 201,
        rating: 5,
      );
      expect(review, isA<Review>());
      expect(review.id, 1);
      expect(review.bookingId, 101);
      expect(review.customerId, 'customer1');
      expect(review.salonId, 201);
      expect(review.rating, 5);
      expect(review.comment, isNull);
    });

    test('Review.fromJson creates a valid object', () {
      final json = {
        'id': 2,
        'booking_id': 102,
        'customer_id': 'customer2',
        'salon_id': 202,
        'rating': 4,
        'comment': 'Great service!',
        'created_at': '2026-01-03T16:00:00.000Z',
        'customer': {
          'id': 'customer2',
          'full_name': 'Customer Two',
        },
      };

      final review = Review.fromJson(json);

      expect(review.id, 2);
      expect(review.bookingId, 102);
      expect(review.customerId, 'customer2');
      expect(review.salonId, 202);
      expect(review.rating, 4);
      expect(review.comment, 'Great service!');
      expect(review.createdAt, DateTime.parse('2026-01-03T16:00:00.000Z'));
      expect(review.customer, isA<Profile>());
      expect(review.customer!.fullName, 'Customer Two');
    });

    test('Review.toJson converts a valid object to JSON', () {
      final review = Review(
        id: 3,
        bookingId: 103,
        customerId: 'customer3',
        salonId: 203,
        rating: 3,
        comment: 'Could be better',
        createdAt: DateTime.parse('2026-01-03T17:00:00.000Z'),
        customer: Profile(id: 'customer3', fullName: 'Customer Three'),
      );

      final json = review.toJson();

      expect(json['id'], 3);
      expect(json['booking_id'], 103);
      expect(json['customer_id'], 'customer3');
      expect(json['salon_id'], 203);
      expect(json['rating'], 3);
      expect(json['comment'], 'Could be better');
      expect(json['created_at'], '2026-01-03T17:00:00.000Z');
      expect(json['customer'], isA<Map<String, dynamic>>());
      expect(json['customer']['full_name'], 'Customer Three');
    });

    test('Review.toJson converts object with nullables to JSON correctly', () {
      final review = Review(
        id: 4,
        bookingId: 104,
        customerId: 'customer4',
        salonId: 204,
        rating: 5,
      );

      final json = review.toJson();

      expect(json['id'], 4);
      expect(json['booking_id'], 104);
      expect(json['customer_id'], 'customer4');
      expect(json['salon_id'], 204);
      expect(json['rating'], 5);
      expect(json['comment'], isNull);
      expect(json['created_at'], isNull);
      expect(json['customer'], isNull);
    });
  });
}