import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/service.dart';

void main() {
  group('Service Tests', () {
    test('Service can be instantiated', () {
      final service = Service(
        id: 1,
        name: 'Haircut',
        price: 25.0,
        durationMinutes: 30,
      );
      expect(service, isA<Service>());
      expect(service.id, 1);
      expect(service.name, 'Haircut');
      expect(service.price, 25.0);
      expect(service.durationMinutes, 30);
      expect(service.salonId, isNull);
      expect(service.categoryId, isNull);
      expect(service.description, isNull);
      expect(service.imageUrl, isNull);
    });

    test('Service.fromJson creates a valid object', () {
      final json = {
        'id': 2,
        'salon_id': 101,
        'category_id': 201,
        'name': 'Coloring',
        'description': 'Full hair coloring service.',
        'price': 80.0,
        'duration_minutes': 120,
        'image_url': 'https://example.com/coloring.jpg',
      };

      final service = Service.fromJson(json);

      expect(service.id, 2);
      expect(service.salonId, 101);
      expect(service.categoryId, 201);
      expect(service.name, 'Coloring');
      expect(service.description, 'Full hair coloring service.');
      expect(service.price, 80.0);
      expect(service.durationMinutes, 120);
      expect(service.imageUrl, 'https://example.com/coloring.jpg');
    });

    test('Service.toJson converts a valid object to JSON', () {
      final service = Service(
        id: 3,
        salonId: 102,
        categoryId: 202,
        name: 'Manicure',
        description: 'Classic manicure.',
        price: 35.0,
        durationMinutes: 45,
        imageUrl: 'https://example.com/manicure.jpg',
      );

      final json = service.toJson();

      expect(json['id'], 3);
      expect(json['salon_id'], 102);
      expect(json['category_id'], 202);
      expect(json['name'], 'Manicure');
      expect(json['description'], 'Classic manicure.');
      expect(json['price'], 35.0);
      expect(json['duration_minutes'], 45);
      expect(json['image_url'], 'https://example.com/manicure.jpg');
    });

    test('Service.toJson converts object with nullables to JSON correctly', () {
      final service = Service(
        id: 4,
        name: 'Beard Trim',
        price: 15.0,
        durationMinutes: 15,
      );

      final json = service.toJson();

      expect(json['id'], 4);
      expect(json['name'], 'Beard Trim');
      expect(json['price'], 15.0);
      expect(json['duration_minutes'], 15);
      expect(json['salon_id'], isNull);
      expect(json['category_id'], isNull);
      expect(json['description'], isNull);
      expect(json['image_url'], isNull);
    });
  });
}