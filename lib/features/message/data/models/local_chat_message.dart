import 'package:hive/hive.dart';
import 'package:microvibe/features/message/domain/entities/chat_message_entity.dart';

@HiveType(typeId: 1)
class LocalChatMessage extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  int conversationId;

  @HiveField(2)
  int senderId;

  @HiveField(3)
  int receiverId;

  @HiveField(4)
  bool isMine;

  @HiveField(5)
  String content;

  @HiveField(6)
  int type;

  @HiveField(7)
  bool isRead;

  @HiveField(8)
  String? mediaUrl;

  @HiveField(9)
  int? videoId;

  @HiveField(10)
  DateTime createdAt;

  LocalChatMessage({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.receiverId,
    required this.isMine,
    required this.content,
    required this.type,
    this.isRead = false,
    this.mediaUrl,
    this.videoId,
    required this.createdAt,
  });

  ChatMessageEntity toEntity() {
    return ChatMessageEntity(
      id: id,
      conversationId: conversationId,
      senderId: senderId,
      receiverId: receiverId,
      isMine: isMine,
      content: content,
      type: _mapType(type),
      isRead: isRead,
      createdAt: createdAt,
      imageUrl: type == 2 ? mediaUrl : null,
      videoUrl: type == 3 ? mediaUrl : null,
      audioUrl: type == 4 ? mediaUrl : null,
      videoId: videoId,
      videoCoverUrl: null,
      videoTitle: null,
    );
  }

  static ChatMessageType _mapType(int type) {
    switch (type) {
      case 1:
        return ChatMessageType.text;
      case 2:
        return ChatMessageType.image;
      case 3:
        return ChatMessageType.video;
      case 4:
        return ChatMessageType.audio;
      case 5:
        return ChatMessageType.videoShare;
      default:
        return ChatMessageType.text;
    }
  }
}

class LocalChatMessageAdapter extends TypeAdapter<LocalChatMessage> {
  @override
  final int typeId = 1;

  @override
  LocalChatMessage read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocalChatMessage(
      id: fields[0] as int,
      conversationId: fields[1] as int,
      senderId: fields[2] as int,
      receiverId: fields[3] as int,
      isMine: fields[4] as bool,
      content: fields[5] as String,
      type: fields[6] as int,
      isRead: fields[7] as bool,
      mediaUrl: fields[8] as String?,
      videoId: fields[9] as int?,
      createdAt: fields[10] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, LocalChatMessage obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.conversationId)
      ..writeByte(2)
      ..write(obj.senderId)
      ..writeByte(3)
      ..write(obj.receiverId)
      ..writeByte(4)
      ..write(obj.isMine)
      ..writeByte(5)
      ..write(obj.content)
      ..writeByte(6)
      ..write(obj.type)
      ..writeByte(7)
      ..write(obj.isRead)
      ..writeByte(8)
      ..write(obj.mediaUrl)
      ..writeByte(9)
      ..write(obj.videoId)
      ..writeByte(10)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocalChatMessageAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
