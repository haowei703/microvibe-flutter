import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/utils/logger_utils.dart';
import 'package:microvibe/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:microvibe/features/message/domain/entities/chat_message_entity.dart';
import 'package:microvibe/features/message/data/models/local_chat_message.dart';
import 'package:microvibe/features/message/data/models/local_chat_conversation.dart';
import 'package:microvibe/features/message/data/datasources/chat_local_data_source.dart';
import 'package:microvibe/features/message/domain/entities/conversation_entity.dart';
import 'package:microvibe/features/message/domain/usecases/get_chat_history.dart';
import 'package:microvibe/features/message/domain/usecases/send_message.dart';
import 'package:microvibe/features/message/domain/usecases/delete_chat_message.dart';
import 'package:microvibe/features/message/domain/usecases/create_or_get_conversation.dart';
import 'package:microvibe/features/message/domain/usecases/watch_messages.dart';
import 'package:microvibe/features/message/domain/usecases/mark_conversation_as_read.dart';
import 'package:microvibe/features/message/domain/usecases/mark_message_as_read.dart';
import 'package:microvibe/core/network/file_remote_data_source.dart';

part 'chat_event.dart';

part 'chat_state.dart';
part 'chat_bloc.freezed.dart';

@injectable
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final GetChatHistoryUseCase _getChatHistoryUseCase;
  final SendMessageUseCase _sendMessageUseCase;
  final DeleteChatMessageUseCase _deleteChatMessageUseCase;
  final CreateOrGetConversationUseCase _createOrGetConversationUseCase;
  final ChatLocalDataSource _localDataSource;
  final WatchMessagesUseCase _watchMessagesUseCase;
  final MarkConversationAsReadUseCase _markConversationAsReadUseCase;
  final MarkMessageAsReadUseCase _markMessageAsReadUseCase;
  final AuthLocalDataSource _authLocalDataSource;
  final FileRemoteDataSource _fileRemoteDataSource;

  StreamSubscription? _messageSubscription;
  int _currentUserId = 0;

  ChatBloc(
    this._getChatHistoryUseCase,
    this._sendMessageUseCase,
    this._deleteChatMessageUseCase,
    this._createOrGetConversationUseCase,
    this._localDataSource,
    this._watchMessagesUseCase,
    this._markConversationAsReadUseCase,
    this._markMessageAsReadUseCase,
    this._authLocalDataSource,
    this._fileRemoteDataSource,
    @factoryParam ConversationEntity? initialConversation,
  ) : super(ChatState(conversation: initialConversation)) {
    _messageSubscription = _watchMessagesUseCase().listen((message) {
      final currentConvId = state.conversation?.id;
      if (currentConvId != null && message.conversationId == currentConvId) {
        add(ChatEvent.receiveMessage(message: message));
      }
    });

    on<LoadMessages>(_onLoadMessages);
    on<SendMessage>(_onSendMessage);
    on<ReceiveMessage>(_onReceiveMessage);
    on<DeleteMessage>(_onDeleteMessage);
  }

  @override
  Future<void> close() {
    _messageSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadMessages(
    LoadMessages event,
    Emitter<ChatState> emit,
  ) async {
    emit(state.copyWith(status: ChatStatus.loading));

    // 1. 获取当前用户ID
    final userResult = await _authLocalDataSource.getUser().run();
    _currentUserId = userResult.fold(
      (_) => 0,
      (option) => option.fold(() => 0, (user) => user.id),
    );

    ConversationEntity? conversation = state.conversation;

    // 2. 如果没有初始实体，尝试通过 targetUserId 获取或创建
    if (conversation == null && event.targetUserId != null) {
      LoggerUtils.d(
        'ChatBloc: Getting or creating conversation for user ${event.targetUserId}',
      );
      final convResult = await _createOrGetConversationUseCase(
        event.targetUserId!,
      ).run();
      convResult.fold(
        (failure) {
          emit(
            state.copyWith(
              status: ChatStatus.failure,
              errorMessage: '获取会话失败: ${failure.message}',
            ),
          );
        },
        (entity) {
          conversation = entity;
          emit(state.copyWith(conversation: entity));
        },
      );
    }
    // 或者如果只有 conversationId，也尝试加载上下文（可选，目前直接使用传参或本地占位）
    else if (conversation == null && event.conversationId != null) {
      conversation = ConversationEntity(
        id: event.conversationId!,
        userId: 0, // 暂时未知，由后续接口或本地数据补充
        title: event.username ?? '加载中...',
        subtitle: '',
        avatar: event.avatarUrl ?? '',
        unreadCount: 0,
        timeStr: '',
      );
      emit(state.copyWith(conversation: conversation));
    }

    if (conversation == null) {
      emit(
        state.copyWith(status: ChatStatus.failure, errorMessage: '无法确定会话上下文'),
      );
      return;
    }

    final conversationId = conversation!.id;
    _markConversationAsReadUseCase(conversationId).run();

    // 3. 保存/更新本地会话占位
    await _localDataSource.saveConversation(
      LocalChatConversation(
        id: conversationId,
        userId: conversation!.userId,
        nickname: conversation!.title,
        avatarUrl: conversation!.avatar,
        lastTime: DateTime.now(),
        isInitial: true,
      ),
    );

    // 4. 加载本地消息
    final localMessages = await _localDataSource.getMessages(conversationId);
    if (localMessages.isNotEmpty) {
      emit(
        state.copyWith(
          status: ChatStatus.success,
          messages: localMessages.map((m) => m.toEntity()).toList(),
        ),
      );
    }

    // 5. 加载远程历史
    final result = await _getChatHistoryUseCase(
      conversationId: conversationId,
      page: 1,
      pageSize: 50,
    ).run();

    await result.fold(
      (failure) async {
        if (localMessages.isEmpty) {
          emit(
            state.copyWith(
              status: ChatStatus.failure,
              errorMessage: failure.message,
            ),
          );
        }
      },
      (pageData) async {
        final remoteMessages = pageData.list;

        // 清除本地所有消息，避免临时 ID 和真实 ID 的重复
        await _localDataSource.deleteAllMessages(conversationId);

        // 重新保存远程消息到本地（使用真实 ID）
        for (final msg in remoteMessages) {
          await _localDataSource.saveMessage(
            LocalChatMessage(
              id: msg.id,
              conversationId: conversationId,
              senderId: msg.senderId,
              receiverId: msg.receiverId,
              type: _mapTypeToInt(msg.type),
              content: msg.content,
              mediaUrl: msg.imageUrl ?? msg.videoUrl ?? msg.audioUrl,
              videoId: msg.videoId,
              createdAt: msg.createdAt,
              isMine: msg.isMine,
              isRead: msg.isRead,
            ),
          );
        }

        // 更新会话最新状态
        if (remoteMessages.isNotEmpty) {
          final lastMsg = remoteMessages.first;
          await _localDataSource.saveConversation(
            LocalChatConversation(
              id: conversationId,
              userId: conversation!.userId,
              nickname: conversation!.title,
              avatarUrl: conversation!.avatar,
              lastMessage: lastMsg.content,
              lastTime: lastMsg.createdAt,
              isInitial: false,
              unreadCount: 0,
            ),
          );
        }

        emit(
          state.copyWith(status: ChatStatus.success, messages: remoteMessages),
        );
      },
    );
  }

  Future<void> _onSendMessage(
    SendMessage event,
    Emitter<ChatState> emit,
  ) async {
    final conversation = state.conversation;
    if (conversation == null) {
      emit(state.copyWith(errorMessage: '会话未就绪'));
      return;
    }

    final tempId = DateTime.now().millisecondsSinceEpoch;
    final newMessage = ChatMessageEntity(
      id: tempId,
      senderId: _currentUserId,
      receiverId: conversation.userId,
      conversationId: conversation.id,
      type: event.type,
      content: event.content,
      createdAt: DateTime.now(),
      isMine: true,
      isRead: false,
      imageUrl: (event.type == ChatMessageType.image)
          ? (event.mediaUrl ?? event.localFilePath)
          : null,
      videoUrl: (event.type == ChatMessageType.video)
          ? (event.mediaUrl ?? event.localFilePath)
          : null,
      audioUrl: (event.type == ChatMessageType.audio)
          ? (event.mediaUrl ?? event.localFilePath)
          : null,
      videoId: event.videoId,
      isUploading: event.localFilePath != null, // 如果有本地文件，标记为上传中
      uploadProgress: 0.0,
    );

    // 乐观更新（降序列表，新消息添加到开头）
    emit(state.copyWith(messages: [newMessage, ...state.messages]));

    String? mediaUrl = event.mediaUrl;
    if (mediaUrl == null && event.localFilePath != null) {
      // 更新上传进度为 10%
      final updatedMessage = newMessage.copyWith(uploadProgress: 0.1);
      final updatedMessages = state.messages
          .map((m) => m.id == tempId ? updatedMessage : m)
          .toList();
      emit(state.copyWith(messages: updatedMessages));

      final uploadResult = await _fileRemoteDataSource
          .uploadFile(event.localFilePath!)
          .run();

      mediaUrl = uploadResult.fold((failure) {
        LoggerUtils.e('Upload failed: ${failure.message}');
        return null;
      }, (url) => url);

      if (mediaUrl == null) {
        // 上传失败，移除消息
        final updatedMessages = state.messages
            .where((m) => m.id != tempId)
            .toList();
        emit(state.copyWith(messages: updatedMessages, errorMessage: '媒体上传失败'));
        return;
      }

      // 上传成功，更新进度为 90%
      final uploadedMessage = newMessage.copyWith(
        imageUrl: (event.type == ChatMessageType.image) ? mediaUrl : null,
        videoUrl: (event.type == ChatMessageType.video) ? mediaUrl : null,
        audioUrl: (event.type == ChatMessageType.audio) ? mediaUrl : null,
        uploadProgress: 0.9,
      );
      final uploadedMessages = state.messages
          .map((m) => m.id == tempId ? uploadedMessage : m)
          .toList();
      emit(state.copyWith(messages: uploadedMessages));
    }

    final result = await _sendMessageUseCase(
      conversationId: conversation.id,
      content: event.content,
      type: _mapTypeToInt(event.type),
      mediaUrl: mediaUrl,
      videoId: event.videoId,
    ).run();

    await result.fold(
      (failure) async {
        // 发送失败，移除乐观更新的消息（保持降序）
        final updatedMessages = state.messages
            .where((m) => m.id != tempId)
            .toList();
        emit(
          state.copyWith(
            messages: updatedMessages,
            errorMessage: failure.message,
          ),
        );
      },
      (_) async {
        // 发送成功，标记上传完成
        final completedMessage = state.messages
            .firstWhere((m) => m.id == tempId)
            .copyWith(isUploading: false, uploadProgress: 1.0);
        final completedMessages = state.messages
            .map((m) => m.id == tempId ? completedMessage : m)
            .toList();
        emit(state.copyWith(messages: completedMessages));

        // 保存到本地（使用网络 URL）
        await _localDataSource.saveMessage(
          LocalChatMessage(
            id: tempId,
            conversationId: conversation.id,
            senderId: _currentUserId,
            receiverId: conversation.userId,
            type: _mapTypeToInt(event.type),
            content: event.content,
            mediaUrl: mediaUrl,
            videoId: event.videoId,
            createdAt: completedMessage.createdAt,
            isMine: true,
            isRead: false,
          ),
        );

        // 更新会话列表项
        final session = LocalChatConversation(
          id: conversation.id,
          userId: conversation.userId,
          nickname: conversation.title,
          avatarUrl: conversation.avatar,
          lastMessage: event.type == ChatMessageType.text
              ? event.content
              : '[媒体消息]',
          lastTime: DateTime.now(),
          isInitial: false,
        );
        await _localDataSource.saveConversation(session);
      },
    );
  }

  Future<void> _onReceiveMessage(
    ReceiveMessage event,
    Emitter<ChatState> emit,
  ) async {
    final message = event.message;
    final conversation = state.conversation;
    if (conversation == null || message.conversationId != conversation.id) {
      return;
    }

    // 增强的去重逻辑：检查真实 ID 和内容+时间戳的组合
    // 1. 检查是否已存在相同 ID 的消息
    if (state.messages.any((m) => m.id == message.id)) return;

    // 2. 检查是否存在相同发送者、内容和时间（容忍 5 秒误差）的消息
    // 这可以防止乐观更新的消息和 WebSocket 推送的消息重复
    final isDuplicate = state.messages.any((m) {
      return m.senderId == message.senderId &&
          m.content == message.content &&
          m.type == message.type &&
          (m.createdAt.difference(message.createdAt).abs().inSeconds < 5);
    });

    if (isDuplicate) {
      LoggerUtils.d('ChatBloc: 检测到重复消息，已忽略');
      return;
    }

    // 保存到 Hive
    await _localDataSource.saveMessage(
      LocalChatMessage(
        id: message.id,
        conversationId: conversation.id,
        senderId: message.senderId,
        receiverId: message.receiverId,
        type: _mapTypeToInt(message.type),
        content: message.content,
        mediaUrl: message.imageUrl ?? message.videoUrl ?? message.audioUrl,
        videoId: message.videoId,
        createdAt: message.createdAt,
        isMine: message.isMine,
        isRead: message.isRead,
      ),
    );

    // 自动已读
    if (!message.isMine) {
      _markMessageAsReadUseCase(message.id).run();
    }

    // 更新会话列表项
    final session = LocalChatConversation(
      id: conversation.id,
      userId: conversation.userId,
      nickname: conversation.title,
      avatarUrl: conversation.avatar,
      lastMessage: message.type == ChatMessageType.text
          ? message.content
          : '[媒体消息]',
      lastTime: message.createdAt,
      isInitial: false,
    );
    await _localDataSource.saveConversation(session);

    // 降序列表，新消息添加到开头
    emit(state.copyWith(messages: [message, ...state.messages]));
  }

  Future<void> _onDeleteMessage(
    DeleteMessage event,
    Emitter<ChatState> emit,
  ) async {
    final result = await _deleteChatMessageUseCase(event.messageId).run();
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) async {
        await _localDataSource.deleteMessage(event.messageId);
        final messages = state.messages
            .where((m) => m.id != event.messageId)
            .toList();
        emit(state.copyWith(messages: messages));
      },
    );
  }

  int _mapTypeToInt(ChatMessageType type) {
    switch (type) {
      case ChatMessageType.text:
        return 1;
      case ChatMessageType.image:
        return 2;
      case ChatMessageType.video:
        return 3;
      case ChatMessageType.audio:
        return 4;
      case ChatMessageType.videoShare:
        return 5;
    }
  }
}
