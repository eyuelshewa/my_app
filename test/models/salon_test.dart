import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/salon.dart';

void main() {
  group('Salon Tests', () {
    test('Salon can be instantiated', () {
      final salon = Salon(
        id: 1,
        name: 'My Salon',
      );
      expect(salon, isA<Salon>());
      expect(salon.id, 1);
      expect(salon.name, 'My Salon');
      expect(salon.rating, 0.0); // Default value
      expect(salon.description, isNull);
    });

    test('Salon.fromJson creates a valid object', () {
      final json = {
        'id': 2,
        'name': 'Great Cuts',
        'description': 'A fantastic place for a haircut.',
        'address': '123 Main St',
        'latitude': 34.052235,
        'longitude': -118.243683,
        'image_url': 'https://example.com/great_cuts.jpg',
        'rating': 4.5,
        'created_at': '2026-01-03T18:00:00.000Z',
      };

      final salon = Salon.fromJson(json);

      expect(salon.id, 2);
      expect(salon.name, 'Great Cuts');
      expect(salon.description, 'A fantastic place for a haircut.');
      expect(salon.address, '123 Main St');
      expect(salon.latitude, 34.052235);
      expect(salon.longitude, -118.243683);
      expect(salon.imageUrl, 'https://example.com/great_cuts.jpg');
      expect(salon.rating, 4.5);
      expect(salon.createdAt, DateTime.parse('2026-01-03T18:00:00.000Z'));
    });

    test('Salon.toJson converts a valid object to JSON', () {
      final salon = Salon(
        id: 3,
        name: 'Stylish Spot',
        description: 'Your go-to for style.',
        address: '456 Oak Ave',
        latitude: 34.0,
        longitude: -118.0,
        imageUrl: 'https://example.com/stylish_spot.jpg',
        rating: 4.8,
        createdAt: DateTime.parse('2026-01-03T19:00:00.000Z'),
      );

      final json = salon.toJson();

      expect(json['id'], 3);
      expect(json['name'], 'Stylish Spot');
      expect(json['description'], 'Your go-to for style.');
      expect(json['address'], '456 Oak Ave');
      expect(json['latitude'], 34.0);
      expect(json['longitude'], -118.0);
      expect(json['image_url'], 'https://example.com/stylish_spot.jpg');
      expect(json['rating'], 4.8);
      expect(json['created_at'], '2026-01-03T19:00:00.000Z');
    });

    test('Salon.toJson converts object with nullables to JSON correctly', () {
      final salon = Salon(
        id: 4,
        name: 'Basic Salon',
      );

      final json = salon.toJson();

      expect(json['id'], 4);
      expect(json['name'], 'Basic Salon');
      expect(json['description'], isNull);
      expect(json['address'], isNull);
      expect(json['latitude'], isNull);
      expect(json['longitude'], isNull);
      expect(json['image_url'], isNull);
      expect(json['rating'], 0.0);
      expect(json['created_at'], isNull);
    });
  });
}