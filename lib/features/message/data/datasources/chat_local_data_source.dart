import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/message/data/models/local_chat_message.dart';
import 'package:microvibe/features/message/data/models/local_chat_conversation.dart';
import 'package:microvibe/core/utils/logger_utils.dart';
import 'package:microvibe/features/auth/data/datasources/auth_local_datasource.dart';

abstract class ChatLocalDataSource {
  Future<void> saveConversation(LocalChatConversation conversation);
  Future<List<LocalChatConversation>> getConversations();
  Future<void> deleteConversation(int conversationId);

  Future<void> saveMessage(LocalChatMessage message);
  Future<List<LocalChatMessage>> getMessages(int conversationId);
  Future<void> deleteMessage(int messageId);
  Future<void> deleteAllMessages(int conversationId);

  /// 清除当前用户的所有本地数据（用于退出登录）
  Future<void> clearAllData();
}

@LazySingleton(as: ChatLocalDataSource)
class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  final AuthLocalDataSource _authLocalDataSource;

  ChatLocalDataSourceImpl(this._authLocalDataSource);

  Future<int> _getCurrentUserId() async {
    final userResult = await _authLocalDataSource.getUser().run();
    return userResult.fold(
      (_) => 0,
      (option) => option.fold(() => 0, (user) => user.id),
    );
  }

  Future<String> _getConversationsBoxName() async {
    final userId = await _getCurrentUserId();
    return 'chat_conversations_$userId';
  }

  Future<String> _getMessagesBoxName() async {
    final userId = await _getCurrentUserId();
    return 'chat_messages_$userId';
  }

  Future<Box<LocalChatConversation>> _getConversationsBox() async {
    final boxName = await _getConversationsBoxName();
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<LocalChatConversation>(boxName);
    }
    return await Hive.openBox<LocalChatConversation>(boxName);
  }

  Future<Box<LocalChatMessage>> _getMessagesBox() async {
    final boxName = await _getMessagesBoxName();
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<LocalChatMessage>(boxName);
    }
    return await Hive.openBox<LocalChatMessage>(boxName);
  }

  @override
  Future<void> saveConversation(LocalChatConversation conversation) async {
    final box = await _getConversationsBox();
    final key = conversation.id;
    await box.put(key, conversation);
    LoggerUtils.d(
      'ChatLocalDataSource: Saved conversation with key $key, lastMessage: ${conversation.lastMessage}',
    );
  }

  @override
  Future<List<LocalChatConversation>> getConversations() async {
    final box = await _getConversationsBox();
    final conversations = box.values.toList();
    LoggerUtils.d(
      'ChatLocalDataSource: Retrieved ${conversations.length} conversations from Hive',
    );
    conversations.sort((a, b) => b.lastTime.compareTo(a.lastTime));
    return conversations;
  }

  @override
  Future<void> deleteConversation(int conversationId) async {
    final box = await _getConversationsBox();
    await box.delete(conversationId);
    await deleteAllMessages(conversationId);
  }

  @override
  Future<void> saveMessage(LocalChatMessage message) async {
    final box = await _getMessagesBox();
    await box.put(message.id.toString(), message);
  }

  @override
  Future<List<LocalChatMessage>> getMessages(int conversationId) async {
    final box = await _getMessagesBox();
    final messages = box.values
        .where((msg) => msg.conversationId == conversationId)
        .toList();
    messages.sort(
      (a, b) => b.createdAt.compareTo(a.createdAt),
    ); // Newest first (降序，与后端一致)
    return messages;
  }

  @override
  Future<void> deleteMessage(int messageId) async {
    final box = await _getMessagesBox();
    await box.delete(messageId.toString());
  }

  @override
  Future<void> deleteAllMessages(int conversationId) async {
    final box = await _getMessagesBox();
    final keysToDelete = box.values
        .where((msg) => msg.conversationId == conversationId)
        .map((msg) => msg.id.toString())
        .toList();
    await box.deleteAll(keysToDelete);
  }

  @override
  Future<void> clearAllData() async {
    try {
      final conversationsBox = await _getConversationsBox();
      final messagesBox = await _getMessagesBox();

      await conversationsBox.clear();
      await messagesBox.clear();

      LoggerUtils.i('ChatLocalDataSource: Cleared all local chat data');
    } catch (e) {
      LoggerUtils.e('ChatLocalDataSource: Failed to clear data: $e');
    }
  }
}
