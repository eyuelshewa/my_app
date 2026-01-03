import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/chat.dart';
import 'package:my_app/models/profile.dart';
import 'package:my_app/models/salon.dart';

void main() {
  group('ChatRoom Tests', () {
    test('ChatRoom can be instantiated', () {
      final chatRoom = ChatRoom(
        id: 1,
        customerId: 'customer1',
        salonId: 101,
      );
      expect(chatRoom, isA<ChatRoom>());
      expect(chatRoom.id, 1);
      expect(chatRoom.customerId, 'customer1');
      expect(chatRoom.salonId, 101);
    });

    test('ChatRoom.fromJson creates a valid object', () {
      final json = {
        'id': 2,
        'customer_id': 'customer2',
        'salon_id': 102,
        'created_at': '2026-01-03T12:00:00.000Z',
        'customer': {
          'id': 'customer2',
          'full_name': 'customer2_user', // Use full_name
        },
        'salon': {
          'id': 102,
          'name': 'Salon B',
          'address': 'Address B',
          'description': 'Description B',
          'rating': 4.0,
          'latitude': 0.0,
          'longitude': 0.0,
          'image_url': 'imageb.jpg',
        },
        'lastMessage': {
          'id': 1,
          'room_id': 2,
          'sender_id': 'customer2',
          'content': 'Hello',
          'created_at': '2026-01-03T12:05:00.000Z',
        },
      };

      final chatRoom = ChatRoom.fromJson(json);

      expect(chatRoom.id, 2);
      expect(chatRoom.customerId, 'customer2');
      expect(chatRoom.salonId, 102);
      expect(chatRoom.createdAt, DateTime.parse('2026-01-03T12:00:00.000Z'));
      expect(chatRoom.customer, isA<Profile>());
      expect(chatRoom.customer!.fullName, 'customer2_user'); // Access fullName
      expect(chatRoom.salon, isA<Salon>());
      expect(chatRoom.salon!.name, 'Salon B');
      expect(chatRoom.lastMessage, isA<ChatMessage>());
      expect(chatRoom.lastMessage!.content, 'Hello');
    });

    test('ChatRoom.toJson converts a valid object to JSON', () {
      final chatRoom = ChatRoom(
        id: 3,
        customerId: 'customer3',
        salonId: 103,
        createdAt: DateTime.parse('2026-01-03T13:00:00.000Z'),
        customer: Profile(id: 'customer3', fullName: 'c3_user'), // Use fullName
        salon: Salon(
          id: 103, name: 'Salon C', address: 'Add C',
          description: 'Desc C',
          rating: 3.5, latitude: 0.0, longitude: 0.0, imageUrl: 'imagec.jpg',
        ),
        lastMessage: ChatMessage(
          id: 2, roomId: 3, senderId: 'customer3', content: 'Hi', createdAt: DateTime.parse('2026-01-03T13:05:00.000Z'),
        ),
      );

      final json = chatRoom.toJson();

      expect(json['id'], 3);
      expect(json['customer_id'], 'customer3');
      expect(json['salon_id'], 103);
      expect(json['created_at'], '2026-01-03T13:00:00.000Z');
      expect(json['customer'], isA<Map<String, dynamic>>());
      expect(json['customer']['full_name'], 'c3_user'); // Access fullName in toJson
      expect(json['salon'], isA<Map<String, dynamic>>());
      expect(json['salon']['name'], 'Salon C');
      expect(json['lastMessage'], isA<Map<String, dynamic>>());
      expect(json['lastMessage']['content'], 'Hi');
    });
  });

  group('ChatMessage Tests', () {
    test('ChatMessage can be instantiated', () {
      final chatMessage = ChatMessage(
        id: 1,
        roomId: 101,
        senderId: 'user1',
        content: 'Test message',
      );
      expect(chatMessage, isA<ChatMessage>());
      expect(chatMessage.id, 1);
      expect(chatMessage.roomId, 101);
      expect(chatMessage.senderId, 'user1');
      expect(chatMessage.content, 'Test message');
    });

    test('ChatMessage.fromJson creates a valid object', () {
      final json = {
        'id': 2,
        'room_id': 102,
        'sender_id': 'user2',
        'content': 'Another message',
        'image_url': 'message_image.jpg',
        'created_at': '2026-01-03T12:30:00.000Z',
      };

      final chatMessage = ChatMessage.fromJson(json);

      expect(chatMessage.id, 2);
      expect(chatMessage.roomId, 102);
      expect(chatMessage.senderId, 'user2');
      expect(chatMessage.content, 'Another message');
      expect(chatMessage.imageUrl, 'message_image.jpg');
      expect(chatMessage.createdAt, DateTime.parse('2026-01-03T12:30:00.000Z'));
    });

    test('ChatMessage.toJson converts a valid object to JSON', () {
      final chatMessage = ChatMessage(
        id: 3,
        roomId: 103,
        senderId: 'user3',
        content: 'Last message',
        imageUrl: 'last_image.png',
        createdAt: DateTime.parse('2026-01-03T13:30:00.000Z'),
      );

      final json = chatMessage.toJson();

      expect(json['id'], 3);
      expect(json['room_id'], 103);
      expect(json['sender_id'], 'user3');
      expect(json['content'], 'Last message');
      expect(json['image_url'], 'last_image.png');
      expect(json['created_at'], '2026-01-03T13:30:00.000Z');
    });
  });
}