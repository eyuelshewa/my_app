// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatRoom _$ChatRoomFromJson(Map<String, dynamic> json) => _ChatRoom(
  id: (json['id'] as num).toInt(),
  customerId: json['customer_id'] as String,
  salonId: (json['salon_id'] as num).toInt(),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  customer: json['customer'] == null
      ? null
      : Profile.fromJson(json['customer'] as Map<String, dynamic>),
  salon: json['salon'] == null
      ? null
      : Salon.fromJson(json['salon'] as Map<String, dynamic>),
  lastMessage: json['lastMessage'] == null
      ? null
      : ChatMessage.fromJson(json['lastMessage'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ChatRoomToJson(_ChatRoom instance) => <String, dynamic>{
  'id': instance.id,
  'customer_id': instance.customerId,
  'salon_id': instance.salonId,
  'created_at': instance.createdAt?.toIso8601String(),
  'customer': instance.customer?.toJson(),
  'salon': instance.salon?.toJson(),
  'lastMessage': instance.lastMessage?.toJson(),
};

_ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) => _ChatMessage(
  id: (json['id'] as num).toInt(),
  roomId: (json['room_id'] as num).toInt(),
  senderId: json['sender_id'] as String,
  content: json['content'] as String?,
  imageUrl: json['image_url'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$ChatMessageToJson(_ChatMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_id': instance.roomId,
      'sender_id': instance.senderId,
      'content': instance.content,
      'image_url': instance.imageUrl,
      'created_at': instance.createdAt?.toIso8601String(),
    };
