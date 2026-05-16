import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/utils/api_helper.dart';
import 'package:retrofit/retrofit.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/comment/data/datasources/comment_remote_datasource.dart';
import 'package:microvibe/features/comment/data/models/comment_model.dart';
import 'package:microvibe/features/comment/data/models/create_comment_request.dart';

part 'comment_remote_datasource_impl.g.dart';

/// Retrofit API client for comment endpoints
@RestApi()
abstract class CommentApiClient {
  factory CommentApiClient(Dio dio, {String baseUrl}) = _CommentApiClient;

  /// Get video comments
  @GET('/api/v1/comments/video/{video_id}')
  Future<ApiResponse<PageData<CommentModel>>> getVideoComments(
    @Path('video_id') int videoId,
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  /// Get comment replies
  @GET('/api/v1/comments/{id}/replies')
  Future<ApiResponse<PageData<CommentModel>>> getCommentReplies(
    @Path('id') int commentId,
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  /// Get comment detail
  @GET('/api/v1/comments/{id}')
  Future<ApiResponse<CommentModel>> getCommentDetail(@Path('id') int commentId);

  /// Create comment
  @POST('/api/v1/comments')
  Future<ApiResponse<CommentModel>> createComment(
    @Body() CreateCommentRequest request,
  );

  /// Delete comment
  @DELETE('/api/v1/comments/{id}')
  Future<ApiResponse<void>> deleteComment(@Path('id') int commentId);

  /// Get received comments
  @GET('/api/v1/users/me/comments/received')
  Future<ApiResponse<PageData<CommentModel>>> getReceivedComments(
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );
}

/// Implementation of CommentRemoteDataSource using Retrofit
@LazySingleton(as: CommentRemoteDataSource)
class CommentRemoteDataSourceImpl implements CommentRemoteDataSource {
  final CommentApiClient apiClient;

  CommentRemoteDataSourceImpl(Dio dio) : apiClient = CommentApiClient(dio);

  @override
  Task<Either<Failure, PageData<CommentModel>>> getVideoComments({
    required int videoId,
    required int page,
    required int pageSize,
  }) {
    return apiCall(() => apiClient.getVideoComments(videoId, page, pageSize));
  }

  @override
  Task<Either<Failure, PageData<CommentModel>>> getCommentReplies({
    required int commentId,
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getCommentReplies(commentId, page, pageSize),
    );
  }

  @override
  Task<Either<Failure, CommentModel>> getCommentDetail({
    required int commentId,
  }) {
    return apiCall(() => apiClient.getCommentDetail(commentId));
  }

  @override
  Task<Either<Failure, CommentModel>> createComment({
    required CreateCommentRequest request,
  }) {
    return apiCall(() => apiClient.createComment(request));
  }

  @override
  Task<Either<Failure, void>> deleteComment({required int commentId}) {
    return apiCall(() => apiClient.deleteComment(commentId));
  }

  @override
  Task<Either<Failure, PageData<CommentModel>>> getReceivedComments({
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getReceivedComments(page, pageSize),
      tag: 'CommentAPI.getReceivedComments',
    );
  }
}
