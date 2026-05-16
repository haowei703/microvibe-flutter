import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class LocalChatConversation extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  int userId;

  @HiveField(2)
  String? nickname;

  @HiveField(3)
  String? avatarUrl;

  @HiveField(4)
  String? lastMessage;

  @HiveField(5)
  DateTime lastTime;

  @HiveField(6)
  bool isInitial;

  @HiveField(7)
  int unreadCount;

  LocalChatConversation({
    this.id = 0,
    this.userId = 0,
    this.nickname = '',
    this.avatarUrl,
    this.lastMessage,
    required this.lastTime,
    this.isInitial = false,
    this.unreadCount = 0,
  });
}

class LocalChatConversationAdapter extends TypeAdapter<LocalChatConversation> {
  @override
  final int typeId = 0;

  @override
  LocalChatConversation read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocalChatConversation(
      id: fields[0] as int? ?? 0,
      userId: fields[1] as int? ?? 0,
      nickname: fields[2] as String?,
      avatarUrl: fields[3] as String?,
      lastMessage: fields[4] as String?,
      lastTime: fields[5] as DateTime,
      isInitial: fields[6] as bool,
      unreadCount: fields[7] as int,
    );
  }

  @override
  void write(BinaryWriter writer, LocalChatConversation obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.nickname)
      ..writeByte(3)
      ..write(obj.avatarUrl)
      ..writeByte(4)
      ..write(obj.lastMessage)
      ..writeByte(5)
      ..write(obj.lastTime)
      ..writeByte(6)
      ..write(obj.isInitial)
      ..writeByte(7)
      ..write(obj.unreadCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocalChatConversationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
