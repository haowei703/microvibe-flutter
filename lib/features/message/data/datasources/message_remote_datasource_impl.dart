import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/network/unread_count_response.dart';
import 'package:microvibe/core/utils/api_helper.dart';
import 'package:microvibe/features/message/data/datasources/message_remote_datasource.dart';
import 'package:microvibe/features/message/data/models/chat_message_model.dart';
import 'package:microvibe/features/message/data/models/conversation_model.dart';
import 'package:microvibe/features/message/data/models/create_conversation_request.dart';
import 'package:microvibe/features/message/data/models/send_message_request.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'message_remote_datasource_impl.g.dart';

@RestApi()
abstract class MessageApiClient {
  factory MessageApiClient(Dio dio, {String baseUrl}) = _MessageApiClient;

  @GET('/api/v1/messages/conversations')
  Future<ApiResponse<PageData<ConversationModel>>> getConversations();

  @POST('/api/v1/messages/conversations')
  Future<ApiResponse<ConversationModel>> createOrGetConversation(
    @Body() CreateConversationRequest body,
  );

  @GET('/api/v1/messages/conversations/{id}')
  Future<ApiResponse<PageData<ChatMessageModel>>> getChatHistory(
    @Path('id') int conversationId,
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @POST('/api/v1/messages/send')
  Future<ApiResponse<void>> sendMessage(@Body() SendMessageRequest body);

  @GET('/api/v1/messages/unread/count')
  Future<ApiResponse<UnreadCountResponse>> getUnreadCount();

  @POST('/api/v1/messages/{id}/read')
  Future<ApiResponse<void>> markAsRead(@Path('id') int id);

  @POST('/api/v1/messages/conversations/{id}/read')
  Future<ApiResponse<void>> markConversationAsRead(
    @Path('id') int conversationId,
  );

  @DELETE('/api/v1/messages/{id}')
  Future<ApiResponse<void>> deleteMessage(@Path('id') int id);
}

@LazySingleton(as: MessageRemoteDataSource)
class MessageRemoteDataSourceImpl implements MessageRemoteDataSource {
  final MessageApiClient apiClient;

  MessageRemoteDataSourceImpl(Dio dio) : apiClient = MessageApiClient(dio);

  @override
  Task<Either<Failure, PageData<ConversationModel>>> getConversations() {
    return apiCall(
      () => apiClient.getConversations(),
      tag: 'MessageAPI.getConversations',
    );
  }

  @override
  Task<Either<Failure, ConversationModel>> createOrGetConversation(
    int targetUserId,
  ) {
    return apiCall(
      () => apiClient.createOrGetConversation(
        CreateConversationRequest(targetUserId: targetUserId),
      ),
      tag: 'MessageAPI.createOrGetConversation',
    );
  }

  @override
  Task<Either<Failure, PageData<ChatMessageModel>>> getChatHistory({
    required int conversationId,
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getChatHistory(conversationId, page, pageSize),
      tag: 'MessageAPI.getChatHistory',
    );
  }

  @override
  Task<Either<Failure, void>> sendMessage({
    required int conversationId,
    required String content,
    int type = 1,
    String? mediaUrl,
    int? videoId,
  }) {
    return apiCall(
      () => apiClient.sendMessage(
        SendMessageRequest(
          conversationId: conversationId,
          content: content,
          type: type,
          mediaUrl: mediaUrl,
          videoId: videoId,
        ),
      ),
      tag: 'MessageAPI.sendMessage',
    );
  }

  @override
  Task<Either<Failure, int>> getUnreadCount() {
    return apiCall(
      () => apiClient.getUnreadCount(),
      tag: 'MessageAPI.getUnreadCount',
    ).map((either) => either.map((response) => response.count));
  }

  @override
  Task<Either<Failure, void>> markAsRead(int messageId) {
    return apiCall(
      () => apiClient.markAsRead(messageId),
      tag: 'MessageAPI.markAsRead',
    );
  }

  @override
  Task<Either<Failure, void>> markConversationAsRead(int conversationId) {
    return apiCall(
      () => apiClient.markConversationAsRead(conversationId),
      tag: 'MessageAPI.markConversationAsRead',
    );
  }

  @override
  Task<Either<Failure, void>> deleteMessage(int messageId) {
    return apiCall(
      () => apiClient.deleteMessage(messageId),
      tag: 'MessageAPI.deleteMessage',
    );
  }
}
