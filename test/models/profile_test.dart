import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/profile.dart';

void main() {
  group('Profile Tests', () {
    test('Profile can be instantiated', () {
      final profile = Profile(
        id: 'user123',
        fullName: 'John Doe',
      );
      expect(profile, isA<Profile>());
      expect(profile.id, 'user123');
      expect(profile.fullName, 'John Doe');
      expect(profile.role, 'customer'); // Default value
      expect(profile.loyaltyPoints, 0); // Default value
      expect(profile.avatarUrl, isNull);
    });

    test('Profile.fromJson creates a valid object', () {
      final json = {
        'id': 'user456',
        'full_name': 'Jane Smith',
        'avatar_url': 'https://example.com/jane.jpg',
        'role': 'admin',
        'loyalty_points': 100,
        'created_at': '2026-01-03T14:00:00.000Z',
      };

      final profile = Profile.fromJson(json);

      expect(profile.id, 'user456');
      expect(profile.fullName, 'Jane Smith');
      expect(profile.avatarUrl, 'https://example.com/jane.jpg');
      expect(profile.role, 'admin');
      expect(profile.loyaltyPoints, 100);
      expect(profile.createdAt, DateTime.parse('2026-01-03T14:00:00.000Z'));
    });

    test('Profile.toJson converts a valid object to JSON', () {
      final profile = Profile(
        id: 'user789',
        fullName: 'Peter Jones',
        avatarUrl: 'https://example.com/peter.jpg',
        role: 'stylist',
        loyaltyPoints: 50,
        createdAt: DateTime.parse('2026-01-03T15:00:00.000Z'),
      );

      final json = profile.toJson();

      expect(json['id'], 'user789');
      expect(json['full_name'], 'Peter Jones');
      expect(json['avatar_url'], 'https://example.com/peter.jpg');
      expect(json['role'], 'stylist');
      expect(json['loyalty_points'], 50);
      expect(json['created_at'], '2026-01-03T15:00:00.000Z');
    });

    test('Profile.toJson converts object with nullables to JSON correctly', () {
      final profile = Profile(
        id: 'user000',
        fullName: 'Test User',
      );

      final json = profile.toJson();

      expect(json['id'], 'user000');
      expect(json['full_name'], 'Test User');
      expect(json['avatar_url'], isNull);
      expect(json['role'], 'customer');
      expect(json['loyalty_points'], 0);
      expect(json['created_at'], isNull);
    });
  });
}