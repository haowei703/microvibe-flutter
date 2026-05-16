import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/utils/api_helper.dart';
import 'package:microvibe/features/creator/data/models/creator_stats.dart';
import 'package:retrofit/retrofit.dart';

part 'creator_remote_data_source.g.dart';

@RestApi()
abstract class CreatorApiClient {
  factory CreatorApiClient(Dio dio, {String baseUrl}) = _CreatorApiClient;

  @GET('/api/v1/users/me/stats')
  Future<ApiResponse<CreatorStats>> getStats();

  @GET('/api/v1/users/me/stats/trending')
  Future<ApiResponse<List<CreatorTrendingData>>> getTrending();
}

abstract class CreatorRemoteDataSource {
  Task<Either<Failure, CreatorStats>> getStats();
  Task<Either<Failure, List<CreatorTrendingData>>> getTrending();
}

class CreatorRemoteDataSourceImpl implements CreatorRemoteDataSource {
  final CreatorApiClient _client;

  CreatorRemoteDataSourceImpl(this._client);

  @override
  Task<Either<Failure, CreatorStats>> getStats() {
    return apiCall(_client.getStats, tag: 'CreatorAPI.getStats');
  }

  @override
  Task<Either<Failure, List<CreatorTrendingData>>> getTrending() {
    return apiCall(_client.getTrending, tag: 'CreatorAPI.getTrending');
  }
}
