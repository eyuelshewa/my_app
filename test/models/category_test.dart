import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/category.dart';

void main() {
  group('Category Tests', () {
    test('Category can be instantiated', () {
      final category = Category(
        id: 1,
        name: 'Haircuts',
      );
      expect(category, isA<Category>());
      expect(category.id, 1);
      expect(category.name, 'Haircuts');
      expect(category.imageUrl, isNull);
    });

    test('Category.fromJson creates a valid object', () {
      final json = {
        'id': 2,
        'name': 'Manicure',
        'image_url': 'manicure.jpg',
      };

      final category = Category.fromJson(json);

      expect(category.id, 2);
      expect(category.name, 'Manicure');
      expect(category.imageUrl, 'manicure.jpg');
    });

    test('Category.toJson converts a valid object to JSON', () {
      final category = Category(
        id: 3,
        name: 'Pedicure',
        imageUrl: 'pedicure.jpg',
      );

      final json = category.toJson();

      expect(json['id'], 3);
      expect(json['name'], 'Pedicure');
      expect(json['image_url'], 'pedicure.jpg');
    });

    test('Category.toJson converts object with null imageUrl to JSON correctly', () {
      final category = Category(
        id: 4,
        name: 'Facial',
      );

      final json = category.toJson();

      expect(json['id'], 4);
      expect(json['name'], 'Facial');
      expect(json['image_url'], isNull);
    });
  });
}