import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/stylist.dart';
import 'package:my_app/models/profile.dart';

void main() {
  group('Stylist Tests', () {
    test('Stylist can be instantiated', () {
      final stylist = Stylist(
        id: 1,
        profileId: 'stylist123',
      );
      expect(stylist, isA<Stylist>());
      expect(stylist.id, 1);
      expect(stylist.profileId, 'stylist123');
      expect(stylist.rating, 0.0); // Default value
      expect(stylist.isAvailable, true); // Default value
      expect(stylist.specialties, isEmpty); // Default value
    });

    test('Stylist.fromJson creates a valid object', () {
      final json = {
        'id': 2,
        'profile_id': 'stylist456',
        'salon_id': 101,
        'bio': 'Experienced hair stylist.',
        'specialties': ['Haircut', 'Coloring'],
        'rating': 4.7,
        'is_available': false,
        'profile': {
          'id': 'stylist456',
          'full_name': 'Sarah Lee', // Use full_name
        },
      };

      final stylist = Stylist.fromJson(json);

      expect(stylist.id, 2);
      expect(stylist.profileId, 'stylist456');
      expect(stylist.salonId, 101);
      expect(stylist.bio, 'Experienced hair stylist.');
      expect(stylist.specialties, ['Haircut', 'Coloring']);
      expect(stylist.rating, 4.7);
      expect(stylist.isAvailable, false);
      expect(stylist.profile, isA<Profile>());
      expect(stylist.profile!.fullName, 'Sarah Lee');
    });

    test('Stylist.toJson converts a valid object to JSON', () {
      final stylist = Stylist(
        id: 3,
        profileId: 'stylist789',
        salonId: 102,
        bio: 'Creative stylist.',
        specialties: ['Manicure', 'Pedicure'],
        rating: 4.9,
        isAvailable: true,
        profile: Profile(id: 'stylist789', fullName: 'Emily Rose'), // Use fullName
      );

      final json = stylist.toJson();

      expect(json['id'], 3);
      expect(json['profile_id'], 'stylist789');
      expect(json['salon_id'], 102);
      expect(json['bio'], 'Creative stylist.');
      expect(json['specialties'], ['Manicure', 'Pedicure']);
      expect(json['rating'], 4.9);
      expect(json['is_available'], true);
      expect(json['profile'], isA<Map<String, dynamic>>());
      expect(json['profile']['full_name'], 'Emily Rose'); // Access fullName in toJson
    });

    test('Stylist.toJson converts object with default values and nullables to JSON correctly', () {
      final stylist = Stylist(
        id: 4,
        profileId: 'stylist000',
      );

      final json = stylist.toJson();

      expect(json['id'], 4);
      expect(json['profile_id'], 'stylist000');
      expect(json['salon_id'], isNull);
      expect(json['bio'], isNull);
      expect(json['specialties'], isEmpty);
      expect(json['rating'], 0.0);
      expect(json['is_available'], true);
      expect(json['profile'], isNull);
    });
  });
}