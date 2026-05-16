import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/creator/data/datasources/creator_remote_data_source.dart';
import 'package:microvibe/features/video/data/datasources/video_remote_datasource.dart';
import 'package:microvibe/features/comment/data/datasources/comment_remote_datasource.dart';
import 'package:microvibe/features/creator/presentation/bloc/creator_cubit.dart';

@module
abstract class CreatorModule {
  @lazySingleton
  CreatorApiClient provideCreatorApiClient(Dio dio) => CreatorApiClient(dio);

  @lazySingleton
  CreatorRemoteDataSource provideCreatorRemoteDataSource(
    CreatorApiClient client,
  ) => CreatorRemoteDataSourceImpl(client);

  @injectable
  CreatorCubit provideCreatorCubit(
    CreatorRemoteDataSource creatorDataSource,
    VideoRemoteDataSource videoDataSource,
    CommentRemoteDataSource commentDataSource,
  ) => CreatorCubit(creatorDataSource, videoDataSource, commentDataSource);
}
