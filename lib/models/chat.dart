import 'package:freezed_annotation/freezed_annotation.dart';
import 'profile.dart';
import 'salon.dart';

part 'chat.freezed.dart';
part 'chat.g.dart';

@freezed
abstract class ChatRoom with _$ChatRoom {
  @JsonSerializable(explicitToJson: true)
  const factory ChatRoom({
    required int id,
    @JsonKey(name: 'customer_id') required String customerId,
    @JsonKey(name: 'salon_id') required int salonId,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    Profile? customer,
    Salon? salon,
    ChatMessage? lastMessage,
  }) = _ChatRoom;

  factory ChatRoom.fromJson(Map<String, dynamic> json) => _$ChatRoomFromJson(json);
}

@freezed
abstract class ChatMessage with _$ChatMessage {
  @JsonSerializable(explicitToJson: true)
  const factory ChatMessage({
    required int id,
    @JsonKey(name: 'room_id') required int roomId,
    @JsonKey(name: 'sender_id') required String senderId,
    String? content,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _ChatMessage;

  factory ChatMessage.fromJson(Map<String, dynamic> json) => _$ChatMessageFromJson(json);
}
