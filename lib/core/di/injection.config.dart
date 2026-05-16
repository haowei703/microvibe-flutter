// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hive/hive.dart' as _i979;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart'
    as _i161;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/admin/data/datasources/admin_remote_data_source.dart'
    as _i517;
import '../../features/admin/domain/usecases/audit_video_usecase.dart' as _i758;
import '../../features/admin/presentation/bloc/admin_cubit.dart' as _i459;
import '../../features/admin/presentation/bloc/audit_video_bloc.dart' as _i913;
import '../../features/auth/data/datasources/auth_local_datasource.dart'
    as _i992;
import '../../features/auth/data/datasources/auth_remote_datasource.dart'
    as _i161;
import '../../features/auth/data/datasources/auth_remote_datasource_impl.dart'
    as _i1071;
import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/domain/usecases/get_cached_user_usecase.dart'
    as _i389;
import '../../features/auth/domain/usecases/get_current_user_usecase.dart'
    as _i17;
import '../../features/auth/domain/usecases/get_user_by_id_usecase.dart'
    as _i15;
import '../../features/auth/domain/usecases/get_visited.dart' as _i942;
import '../../features/auth/domain/usecases/get_visitors.dart' as _i100;
import '../../features/auth/domain/usecases/login_usecase.dart' as _i188;
import '../../features/auth/domain/usecases/logout_usecase.dart' as _i48;
import '../../features/auth/domain/usecases/oauth_login_usecase.dart' as _i612;
import '../../features/auth/domain/usecases/register_usecase.dart' as _i941;
import '../../features/auth/domain/usecases/update_privacy_settings.dart'
    as _i286;
import '../../features/auth/domain/usecases/update_user_profile.dart' as _i901;
import '../../features/auth/domain/usecases/upload_image_usecase.dart' as _i832;
import '../../features/auth/presentation/bloc/auth_bloc.dart' as _i797;
import '../../features/auth/presentation/bloc/login_bloc.dart' as _i990;
import '../../features/auth/presentation/bloc/register_bloc.dart' as _i690;
import '../../features/comment/data/datasources/comment_remote_datasource.dart'
    as _i402;
import '../../features/comment/data/datasources/comment_remote_datasource_impl.dart'
    as _i685;
import '../../features/comment/data/repositories/comment_repository_impl.dart'
    as _i449;
import '../../features/comment/domain/repositories/comment_repository.dart'
    as _i1048;
import '../../features/comment/domain/usecases/create_comment_usecase.dart'
    as _i565;
import '../../features/comment/domain/usecases/get_comment_replies_usecase.dart'
    as _i384;
import '../../features/comment/domain/usecases/get_video_comments_usecase.dart'
    as _i866;
import '../../features/comment/presentation/bloc/comment_bloc.dart' as _i1053;
import '../../features/creator/data/datasources/creator_remote_data_source.dart'
    as _i206;
import '../../features/creator/di/creator_module.dart' as _i539;
import '../../features/creator/presentation/bloc/creator_cubit.dart' as _i752;
import '../../features/home/presentation/bloc/home_bloc.dart' as _i202;
import '../../features/interaction/data/datasources/interaction_remote_datasource.dart'
    as _i584;
import '../../features/interaction/data/datasources/interaction_remote_datasource_impl.dart'
    as _i434;
import '../../features/interaction/data/repositories/interaction_repository_impl.dart'
    as _i215;
import '../../features/interaction/domain/repositories/interaction_repository.dart'
    as _i611;
import '../../features/interaction/domain/usecases/favorite_video_usecase.dart'
    as _i786;
import '../../features/interaction/domain/usecases/get_favorite_videos_usecase.dart'
    as _i323;
import '../../features/interaction/domain/usecases/get_liked_videos_usecase.dart'
    as _i807;
import '../../features/interaction/domain/usecases/like_comment_usecase.dart'
    as _i955;
import '../../features/interaction/domain/usecases/like_video_usecase.dart'
    as _i894;
import '../../features/message/data/datasources/chat_local_data_source.dart'
    as _i722;
import '../../features/message/data/datasources/message_remote_datasource.dart'
    as _i519;
import '../../features/message/data/datasources/message_remote_datasource_impl.dart'
    as _i329;
import '../../features/message/data/datasources/message_socket_datasource.dart'
    as _i13;
import '../../features/message/data/repositories/message_repository_impl.dart'
    as _i1020;
import '../../features/message/domain/entities/conversation_entity.dart'
    as _i663;
import '../../features/message/domain/repositories/message_repository.dart'
    as _i348;
import '../../features/message/domain/usecases/connect_socket.dart' as _i957;
import '../../features/message/domain/usecases/create_or_get_conversation.dart'
    as _i624;
import '../../features/message/domain/usecases/delete_chat_message.dart'
    as _i662;
import '../../features/message/domain/usecases/delete_chat_session.dart'
    as _i97;
import '../../features/message/domain/usecases/disconnect_socket.dart' as _i475;
import '../../features/message/domain/usecases/get_chat_history.dart' as _i271;
import '../../features/message/domain/usecases/get_conversations.dart' as _i486;
import '../../features/message/domain/usecases/get_unread_message_count.dart'
    as _i61;
import '../../features/message/domain/usecases/mark_conversation_as_read.dart'
    as _i0;
import '../../features/message/domain/usecases/mark_message_as_read.dart'
    as _i994;
import '../../features/message/domain/usecases/send_message.dart' as _i558;
import '../../features/message/domain/usecases/watch_messages.dart' as _i1005;
import '../../features/message/presentation/bloc/chat_bloc.dart' as _i385;
import '../../features/message/presentation/bloc/messages_bloc.dart' as _i1067;
import '../../features/notification/data/datasources/notification_remote_datasource.dart'
    as _i227;
import '../../features/notification/data/datasources/notification_remote_datasource_impl.dart'
    as _i771;
import '../../features/notification/data/repositories/notification_repository_impl.dart'
    as _i407;
import '../../features/notification/domain/repositories/notification_repository.dart'
    as _i630;
import '../../features/notification/domain/usecases/get_notifications.dart'
    as _i405;
import '../../features/notification/domain/usecases/get_unread_notification_count.dart'
    as _i457;
import '../../features/notification/domain/usecases/mark_notification_as_read.dart'
    as _i483;
import '../../features/notification/presentation/bloc/notification_bloc.dart'
    as _i29;
import '../../features/portal/presentation/bloc/portal_bloc.dart' as _i410;
import '../../features/profile/presentation/bloc/history_bloc.dart' as _i663;
import '../../features/profile/presentation/bloc/profile_bloc.dart' as _i469;
import '../../features/profile/presentation/bloc/profile_video_feed_blocs.dart'
    as _i187;
import '../../features/profile/presentation/bloc/user_profile_video_feed_blocs.dart'
    as _i380;
import '../../features/search/data/datasources/search_remote_datasource.dart'
    as _i879;
import '../../features/search/data/datasources/search_remote_datasource_impl.dart'
    as _i653;
import '../../features/search/data/repositories/search_repository_impl.dart'
    as _i1017;
import '../../features/search/domain/repositories/search_repository.dart'
    as _i357;
import '../../features/search/domain/usecases/clear_search_history_usecase.dart'
    as _i743;
import '../../features/search/domain/usecases/get_hot_searches_usecase.dart'
    as _i192;
import '../../features/search/domain/usecases/get_search_history_usecase.dart'
    as _i345;
import '../../features/search/domain/usecases/get_search_suggestions_usecase.dart'
    as _i335;
import '../../features/search/domain/usecases/search_all_usecase.dart' as _i767;
import '../../features/search/domain/usecases/search_hashtags_usecase.dart'
    as _i949;
import '../../features/search/domain/usecases/search_users_usecase.dart'
    as _i214;
import '../../features/search/domain/usecases/search_videos_usecase.dart'
    as _i103;
import '../../features/search/presentation/bloc/search_bloc.dart' as _i552;
import '../../features/search/presentation/bloc/user_search_bloc.dart'
    as _i1008;
import '../../features/social/data/datasources/social_remote_datasource.dart'
    as _i67;
import '../../features/social/data/datasources/social_remote_datasource_impl.dart'
    as _i848;
import '../../features/social/data/repositories/social_repository_impl.dart'
    as _i5;
import '../../features/social/domain/repositories/social_repository.dart'
    as _i640;
import '../../features/social/domain/usecases/block_user_usecase.dart'
    as _i1034;
import '../../features/social/domain/usecases/follow_user_usecase.dart'
    as _i924;
import '../../features/social/domain/usecases/get_followers_usecase.dart'
    as _i265;
import '../../features/social/domain/usecases/get_following_usecase.dart'
    as _i121;
import '../../features/social/presentation/bloc/follow_list_bloc.dart' as _i12;
import '../../features/video/data/datasources/video_local_datasource.dart'
    as _i322;
import '../../features/video/data/datasources/video_remote_datasource.dart'
    as _i1055;
import '../../features/video/data/datasources/video_remote_datasource_impl.dart'
    as _i818;
import '../../features/video/data/repositories/video_repository_impl.dart'
    as _i606;
import '../../features/video/domain/repositories/video_repository.dart'
    as _i247;
import '../../features/video/domain/usecases/clear_video_draft_usecase.dart'
    as _i972;
import '../../features/video/domain/usecases/clear_video_history.dart' as _i44;
import '../../features/video/domain/usecases/delete_video_history.dart'
    as _i577;
import '../../features/video/domain/usecases/get_categories_usecase.dart'
    as _i240;
import '../../features/video/domain/usecases/get_following_videos.dart'
    as _i585;
import '../../features/video/domain/usecases/get_friends_videos.dart' as _i864;
import '../../features/video/domain/usecases/get_my_videos_usecase.dart'
    as _i89;
import '../../features/video/domain/usecases/get_recommended_videos.dart'
    as _i965;
import '../../features/video/domain/usecases/get_user_videos_usecase.dart'
    as _i994;
import '../../features/video/domain/usecases/get_video_detail_usecase.dart'
    as _i109;
import '../../features/video/domain/usecases/get_video_draft_usecase.dart'
    as _i490;
import '../../features/video/domain/usecases/get_video_feed_usecase.dart'
    as _i27;
import '../../features/video/domain/usecases/get_watch_history.dart' as _i275;
import '../../features/video/domain/usecases/record_play_usecase.dart' as _i769;
import '../../features/video/domain/usecases/save_video_draft_usecase.dart'
    as _i700;
import '../../features/video/domain/usecases/update_video_history.dart'
    as _i841;
import '../../features/video/domain/usecases/upload_video_usecase.dart'
    as _i118;
import '../../features/video/presentation/bloc/upload_video_bloc.dart' as _i431;
import '../../features/video/presentation/bloc/video_action_bloc.dart' as _i855;
import '../../features/video/presentation/bloc/video_action_bus.dart' as _i750;
import '../../features/video/presentation/bloc/video_feed_bloc.dart' as _i1040;
import '../../features/video/presentation/controllers/video_playback_manager.dart'
    as _i743;
import '../network/file_remote_data_source.dart' as _i948;
import '../network/http_client.dart' as _i1069;
import '../network/interceptors/auth_interceptor.dart' as _i745;
import '../network/interceptors/response_interceptor.dart' as _i292;
import '../network/network_info.dart' as _i932;
import '../services/deep_link_service.dart' as _i391;
import '../storage/secure_token_manager.dart' as _i78;
import '../utils/storage_utils.dart' as _i678;
import 'storage_module.dart' as _i371;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final httpClientModule = _$HttpClientModule();
    final storageModule = _$StorageModule();
    final creatorModule = _$CreatorModule();
    gh.factory<_i202.HomeBloc>(() => _i202.HomeBloc());
    gh.factory<_i410.PortalBloc>(() => _i410.PortalBloc());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => httpClientModule.secureStorage,
    );
    await gh.lazySingletonAsync<_i460.SharedPreferences>(
      () => httpClientModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i161.InternetConnection>(
      () => httpClientModule.internetConnection,
    );
    gh.lazySingleton<_i292.ResponseInterceptor>(
      () => _i292.ResponseInterceptor(),
    );
    gh.lazySingleton<_i391.DeepLinkService>(() => _i391.DeepLinkService());
    gh.lazySingleton<_i78.SecureTokenManager>(() => _i78.SecureTokenManager());
    gh.lazySingleton<_i750.VideoActionBus>(() => _i750.VideoActionBus());
    gh.lazySingleton<_i743.VideoPlaybackManager>(
      () => _i743.VideoPlaybackManager(),
    );
    await gh.lazySingletonAsync<_i979.Box<dynamic>>(
      () => storageModule.storageBox,
      instanceName: 'storageBox',
      preResolve: true,
    );
    gh.lazySingleton<_i745.AuthInterceptor>(
      () => _i745.AuthInterceptor(gh<_i78.SecureTokenManager>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => httpClientModule.dio(
        gh<_i745.AuthInterceptor>(),
        gh<_i292.ResponseInterceptor>(),
      ),
    );
    gh.lazySingleton<_i519.MessageRemoteDataSource>(
      () => _i329.MessageRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i322.VideoLocalDataSource>(
      () => _i322.VideoLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i678.StorageUtils>(
      () => _i678.StorageUtils(
        gh<_i979.Box<dynamic>>(instanceName: 'storageBox'),
      ),
    );
    gh.lazySingleton<_i932.NetworkInfo>(
      () => _i932.NetworkInfoImpl(gh<_i161.InternetConnection>()),
    );
    gh.lazySingleton<_i992.AuthLocalDataSource>(
      () => _i992.AuthLocalDataSourceImpl(gh<_i78.SecureTokenManager>()),
    );
    gh.lazySingleton<_i517.AdminRemoteDataSource>(
      () => _i517.AdminRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i879.SearchRemoteDataSource>(
      () => _i653.SearchRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i402.CommentRemoteDataSource>(
      () => _i685.CommentRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i948.FileRemoteDataSource>(
      () => _i948.FileRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i584.InteractionRemoteDataSource>(
      () => _i434.InteractionRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1055.VideoRemoteDataSource>(
      () => _i818.VideoRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i67.SocialRemoteDataSource>(
      () => _i848.SocialRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i161.AuthRemoteDataSource>(
      () => _i1071.AuthRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i227.NotificationRemoteDataSource>(
      () => _i771.NotificationRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i611.InteractionRepository>(
      () => _i215.InteractionRepositoryImpl(
        gh<_i584.InteractionRemoteDataSource>(),
      ),
    );
    gh.factory<_i786.FavoriteVideoUseCase>(
      () => _i786.FavoriteVideoUseCase(gh<_i611.InteractionRepository>()),
    );
    gh.factory<_i323.GetFavoriteVideosUseCase>(
      () => _i323.GetFavoriteVideosUseCase(gh<_i611.InteractionRepository>()),
    );
    gh.factory<_i807.GetLikedVideosUseCase>(
      () => _i807.GetLikedVideosUseCase(gh<_i611.InteractionRepository>()),
    );
    gh.factory<_i955.LikeCommentUseCase>(
      () => _i955.LikeCommentUseCase(gh<_i611.InteractionRepository>()),
    );
    gh.factory<_i894.LikeVideoUseCase>(
      () => _i894.LikeVideoUseCase(gh<_i611.InteractionRepository>()),
    );
    gh.lazySingleton<_i206.CreatorApiClient>(
      () => creatorModule.provideCreatorApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1048.CommentRepository>(
      () => _i449.CommentRepositoryImpl(
        remoteDataSource: gh<_i402.CommentRemoteDataSource>(),
      ),
    );
    gh.factory<_i459.AdminCubit>(
      () => _i459.AdminCubit(gh<_i517.AdminRemoteDataSource>()),
    );
    gh.lazySingleton<_i13.MessageSocketDataSource>(
      () => _i13.MessageSocketDataSourceImpl(gh<_i992.AuthLocalDataSource>()),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i722.ChatLocalDataSource>(
      () => _i722.ChatLocalDataSourceImpl(gh<_i992.AuthLocalDataSource>()),
    );
    gh.lazySingleton<_i357.SearchRepository>(
      () => _i1017.SearchRepositoryImpl(gh<_i879.SearchRemoteDataSource>()),
    );
    gh.lazySingleton<_i787.AuthRepository>(
      () => _i153.AuthRepositoryImpl(
        remoteDataSource: gh<_i161.AuthRemoteDataSource>(),
        localDataSource: gh<_i992.AuthLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i348.MessageRepository>(
      () => _i1020.MessageRepositoryImpl(
        gh<_i519.MessageRemoteDataSource>(),
        gh<_i722.ChatLocalDataSource>(),
        gh<_i13.MessageSocketDataSource>(),
      ),
    );
    gh.lazySingleton<_i640.SocialRepository>(
      () => _i5.SocialRepositoryImpl(gh<_i67.SocialRemoteDataSource>()),
    );
    gh.lazySingleton<_i630.NotificationRepository>(
      () => _i407.NotificationRepositoryImpl(
        gh<_i227.NotificationRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i247.VideoRepository>(
      () => _i606.VideoRepositoryImpl(
        remoteDataSource: gh<_i1055.VideoRemoteDataSource>(),
        localDataSource: gh<_i322.VideoLocalDataSource>(),
        networkInfo: gh<_i932.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i743.ClearSearchHistoryUseCase>(
      () => _i743.ClearSearchHistoryUseCase(gh<_i357.SearchRepository>()),
    );
    gh.lazySingleton<_i192.GetHotSearchesUseCase>(
      () => _i192.GetHotSearchesUseCase(gh<_i357.SearchRepository>()),
    );
    gh.lazySingleton<_i345.GetSearchHistoryUseCase>(
      () => _i345.GetSearchHistoryUseCase(gh<_i357.SearchRepository>()),
    );
    gh.lazySingleton<_i335.GetSearchSuggestionsUseCase>(
      () => _i335.GetSearchSuggestionsUseCase(gh<_i357.SearchRepository>()),
    );
    gh.lazySingleton<_i767.SearchAllUseCase>(
      () => _i767.SearchAllUseCase(gh<_i357.SearchRepository>()),
    );
    gh.lazySingleton<_i949.SearchHashtagsUseCase>(
      () => _i949.SearchHashtagsUseCase(gh<_i357.SearchRepository>()),
    );
    gh.lazySingleton<_i214.SearchUsersUseCase>(
      () => _i214.SearchUsersUseCase(gh<_i357.SearchRepository>()),
    );
    gh.lazySingleton<_i103.SearchVideosUseCase>(
      () => _i103.SearchVideosUseCase(gh<_i357.SearchRepository>()),
    );
    gh.lazySingleton<_i206.CreatorRemoteDataSource>(
      () => creatorModule.provideCreatorRemoteDataSource(
        gh<_i206.CreatorApiClient>(),
      ),
    );
    gh.factory<_i565.CreateCommentUseCase>(
      () => _i565.CreateCommentUseCase(gh<_i1048.CommentRepository>()),
    );
    gh.factory<_i384.GetCommentRepliesUseCase>(
      () => _i384.GetCommentRepliesUseCase(gh<_i1048.CommentRepository>()),
    );
    gh.factory<_i866.GetVideoCommentsUseCase>(
      () => _i866.GetVideoCommentsUseCase(gh<_i1048.CommentRepository>()),
    );
    gh.factory<_i389.GetCachedUserUseCase>(
      () => _i389.GetCachedUserUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i17.GetCurrentUserUseCase>(
      () => _i17.GetCurrentUserUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i15.GetUserByIdUseCase>(
      () => _i15.GetUserByIdUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i942.GetVisited>(
      () => _i942.GetVisited(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i100.GetVisitors>(
      () => _i100.GetVisitors(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i188.LoginUseCase>(
      () => _i188.LoginUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i48.LogoutUseCase>(
      () => _i48.LogoutUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i941.RegisterUseCase>(
      () => _i941.RegisterUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i286.UpdatePrivacySettingsUseCase>(
      () => _i286.UpdatePrivacySettingsUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i901.UpdateUserProfileUseCase>(
      () => _i901.UpdateUserProfileUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i832.UploadImageUseCase>(
      () => _i832.UploadImageUseCase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i612.OAuthLoginUseCase>(
      () => _i612.OAuthLoginUseCase(
        gh<_i787.AuthRepository>(),
        gh<_i78.SecureTokenManager>(),
      ),
    );
    gh.factory<_i405.GetNotificationsUseCase>(
      () => _i405.GetNotificationsUseCase(gh<_i630.NotificationRepository>()),
    );
    gh.factory<_i457.GetUnreadNotificationCountUseCase>(
      () => _i457.GetUnreadNotificationCountUseCase(
        gh<_i630.NotificationRepository>(),
      ),
    );
    gh.factory<_i483.MarkNotificationAsReadUseCase>(
      () => _i483.MarkNotificationAsReadUseCase(
        gh<_i630.NotificationRepository>(),
      ),
    );
    gh.factory<_i1034.BlockUserUseCase>(
      () => _i1034.BlockUserUseCase(gh<_i640.SocialRepository>()),
    );
    gh.factory<_i924.FollowUserUseCase>(
      () => _i924.FollowUserUseCase(gh<_i640.SocialRepository>()),
    );
    gh.factory<_i265.GetFollowersUseCase>(
      () => _i265.GetFollowersUseCase(gh<_i640.SocialRepository>()),
    );
    gh.factory<_i121.GetFollowingUseCase>(
      () => _i121.GetFollowingUseCase(gh<_i640.SocialRepository>()),
    );
    gh.factory<_i990.LoginBloc>(
      () => _i990.LoginBloc(gh<_i188.LoginUseCase>()),
    );
    gh.lazySingleton<_i855.VideoActionBloc>(
      () => _i855.VideoActionBloc(
        likeVideo: gh<_i894.LikeVideoUseCase>(),
        followUser: gh<_i924.FollowUserUseCase>(),
        favoriteVideo: gh<_i786.FavoriteVideoUseCase>(),
        videoActionBus: gh<_i750.VideoActionBus>(),
      ),
    );
    gh.factory<_i552.SearchBloc>(
      () => _i552.SearchBloc(
        gh<_i192.GetHotSearchesUseCase>(),
        gh<_i345.GetSearchHistoryUseCase>(),
        gh<_i743.ClearSearchHistoryUseCase>(),
        gh<_i335.GetSearchSuggestionsUseCase>(),
        gh<_i767.SearchAllUseCase>(),
        gh<_i103.SearchVideosUseCase>(),
        gh<_i214.SearchUsersUseCase>(),
        gh<_i949.SearchHashtagsUseCase>(),
      ),
    );
    gh.lazySingleton<_i89.GetMyVideosUseCase>(
      () => _i89.GetMyVideosUseCase(gh<_i247.VideoRepository>()),
    );
    gh.lazySingleton<_i994.GetUserVideosUseCase>(
      () => _i994.GetUserVideosUseCase(gh<_i247.VideoRepository>()),
    );
    gh.factory<_i957.ConnectSocketUseCase>(
      () => _i957.ConnectSocketUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i624.CreateOrGetConversationUseCase>(
      () => _i624.CreateOrGetConversationUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i662.DeleteChatMessageUseCase>(
      () => _i662.DeleteChatMessageUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i97.DeleteChatSessionUseCase>(
      () => _i97.DeleteChatSessionUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i475.DisconnectSocketUseCase>(
      () => _i475.DisconnectSocketUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i271.GetChatHistoryUseCase>(
      () => _i271.GetChatHistoryUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i486.GetConversationsUseCase>(
      () => _i486.GetConversationsUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i61.GetUnreadMessageCountUseCase>(
      () => _i61.GetUnreadMessageCountUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i0.MarkConversationAsReadUseCase>(
      () => _i0.MarkConversationAsReadUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i994.MarkMessageAsReadUseCase>(
      () => _i994.MarkMessageAsReadUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i558.SendMessageUseCase>(
      () => _i558.SendMessageUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i1005.WatchMessagesUseCase>(
      () => _i1005.WatchMessagesUseCase(gh<_i348.MessageRepository>()),
    );
    gh.factory<_i12.FollowingListBloc>(
      () => _i12.FollowingListBloc(
        getFollowingUseCase: gh<_i121.GetFollowingUseCase>(),
        getFollowersUseCase: gh<_i265.GetFollowersUseCase>(),
        followUserUseCase: gh<_i924.FollowUserUseCase>(),
        videoActionBus: gh<_i750.VideoActionBus>(),
      ),
    );
    gh.factory<_i12.FollowersListBloc>(
      () => _i12.FollowersListBloc(
        getFollowingUseCase: gh<_i121.GetFollowingUseCase>(),
        getFollowersUseCase: gh<_i265.GetFollowersUseCase>(),
        followUserUseCase: gh<_i924.FollowUserUseCase>(),
        videoActionBus: gh<_i750.VideoActionBus>(),
      ),
    );
    gh.factory<_i44.ClearVideoHistory>(
      () => _i44.ClearVideoHistory(gh<_i247.VideoRepository>()),
    );
    gh.factory<_i577.DeleteVideoHistory>(
      () => _i577.DeleteVideoHistory(gh<_i247.VideoRepository>()),
    );
    gh.factory<_i585.GetFollowingVideos>(
      () => _i585.GetFollowingVideos(gh<_i247.VideoRepository>()),
    );
    gh.factory<_i864.GetFriendsVideos>(
      () => _i864.GetFriendsVideos(gh<_i247.VideoRepository>()),
    );
    gh.factory<_i965.GetRecommendedVideos>(
      () => _i965.GetRecommendedVideos(gh<_i247.VideoRepository>()),
    );
    gh.factory<_i109.GetVideoDetailUseCase>(
      () => _i109.GetVideoDetailUseCase(gh<_i247.VideoRepository>()),
    );
    gh.factory<_i27.GetVideoFeedUseCase>(
      () => _i27.GetVideoFeedUseCase(gh<_i247.VideoRepository>()),
    );
    gh.factory<_i275.GetWatchHistory>(
      () => _i275.GetWatchHistory(gh<_i247.VideoRepository>()),
    );
    gh.factory<_i769.RecordPlayUseCase>(
      () => _i769.RecordPlayUseCase(gh<_i247.VideoRepository>()),
    );
    gh.factory<_i841.UpdateVideoHistory>(
      () => _i841.UpdateVideoHistory(gh<_i247.VideoRepository>()),
    );
    gh.lazySingleton<_i758.AuditVideoUseCase>(
      () => _i758.AuditVideoUseCase(gh<_i247.VideoRepository>()),
    );
    gh.lazySingleton<_i972.ClearVideoDraftUseCase>(
      () => _i972.ClearVideoDraftUseCase(gh<_i247.VideoRepository>()),
    );
    gh.lazySingleton<_i240.GetCategoriesUseCase>(
      () => _i240.GetCategoriesUseCase(gh<_i247.VideoRepository>()),
    );
    gh.lazySingleton<_i490.GetVideoDraftUseCase>(
      () => _i490.GetVideoDraftUseCase(gh<_i247.VideoRepository>()),
    );
    gh.lazySingleton<_i700.SaveVideoDraftUseCase>(
      () => _i700.SaveVideoDraftUseCase(gh<_i247.VideoRepository>()),
    );
    gh.lazySingleton<_i118.UploadVideoUseCase>(
      () => _i118.UploadVideoUseCase(gh<_i247.VideoRepository>()),
    );
    gh.factory<_i1008.UserSearchBloc>(
      () => _i1008.UserSearchBloc(gh<_i214.SearchUsersUseCase>()),
    );
    gh.lazySingleton<_i797.AuthBloc>(
      () => _i797.AuthBloc(
        gh<_i389.GetCachedUserUseCase>(),
        gh<_i17.GetCurrentUserUseCase>(),
        gh<_i188.LoginUseCase>(),
        gh<_i941.RegisterUseCase>(),
        gh<_i48.LogoutUseCase>(),
        gh<_i612.OAuthLoginUseCase>(),
        gh<_i957.ConnectSocketUseCase>(),
        gh<_i475.DisconnectSocketUseCase>(),
      ),
    );
    gh.factory<_i913.AuditVideoBloc>(
      () => _i913.AuditVideoBloc(gh<_i758.AuditVideoUseCase>()),
    );
    gh.factory<_i752.CreatorCubit>(
      () => creatorModule.provideCreatorCubit(
        gh<_i206.CreatorRemoteDataSource>(),
        gh<_i1055.VideoRemoteDataSource>(),
        gh<_i402.CommentRemoteDataSource>(),
      ),
    );
    gh.factory<_i1067.MessagesBloc>(
      () => _i1067.MessagesBloc(
        gh<_i486.GetConversationsUseCase>(),
        gh<_i405.GetNotificationsUseCase>(),
        gh<_i61.GetUnreadMessageCountUseCase>(),
        gh<_i457.GetUnreadNotificationCountUseCase>(),
        gh<_i97.DeleteChatSessionUseCase>(),
        gh<_i722.ChatLocalDataSource>(),
        gh<_i1005.WatchMessagesUseCase>(),
      ),
    );
    gh.factory<_i431.UploadVideoBloc>(
      () => _i431.UploadVideoBloc(
        gh<_i118.UploadVideoUseCase>(),
        gh<_i240.GetCategoriesUseCase>(),
        gh<_i700.SaveVideoDraftUseCase>(),
        gh<_i490.GetVideoDraftUseCase>(),
        gh<_i972.ClearVideoDraftUseCase>(),
      ),
    );
    gh.factory<_i690.RegisterBloc>(
      () => _i690.RegisterBloc(gh<_i941.RegisterUseCase>()),
    );
    gh.factory<_i1053.CommentBloc>(
      () => _i1053.CommentBloc(
        gh<_i866.GetVideoCommentsUseCase>(),
        gh<_i565.CreateCommentUseCase>(),
        gh<_i955.LikeCommentUseCase>(),
        gh<_i384.GetCommentRepliesUseCase>(),
        gh<_i797.AuthBloc>(),
      ),
    );
    gh.lazySingleton<_i29.NotificationBloc>(
      () => _i29.NotificationBloc(
        gh<_i61.GetUnreadMessageCountUseCase>(),
        gh<_i457.GetUnreadNotificationCountUseCase>(),
        gh<_i1005.WatchMessagesUseCase>(),
        gh<_i348.MessageRepository>(),
      ),
    );
    gh.factory<_i663.HistoryBloc>(
      () => _i663.HistoryBloc(
        getWatchHistory: gh<_i275.GetWatchHistory>(),
        deleteVideoHistory: gh<_i577.DeleteVideoHistory>(),
        clearVideoHistory: gh<_i44.ClearVideoHistory>(),
        getVisitors: gh<_i100.GetVisitors>(),
        getVisited: gh<_i942.GetVisited>(),
      ),
    );
    gh.factory<_i469.ProfileBloc>(
      () => _i469.ProfileBloc(
        getUserByIdUseCase: gh<_i15.GetUserByIdUseCase>(),
        followUserUseCase: gh<_i924.FollowUserUseCase>(),
        updateUserProfileUseCase: gh<_i901.UpdateUserProfileUseCase>(),
        updatePrivacySettingsUseCase: gh<_i286.UpdatePrivacySettingsUseCase>(),
        uploadImageUseCase: gh<_i832.UploadImageUseCase>(),
        authBloc: gh<_i797.AuthBloc>(),
      ),
    );
    gh.factory<_i187.ProfileMeVideoFeedBloc>(
      () => _i187.ProfileMeVideoFeedBloc(
        getRecommendedVideos: gh<_i965.GetRecommendedVideos>(),
        getFollowingVideos: gh<_i585.GetFollowingVideos>(),
        getFriendsVideos: gh<_i864.GetFriendsVideos>(),
        getUserVideosUseCase: gh<_i994.GetUserVideosUseCase>(),
        getMyVideosUseCase: gh<_i89.GetMyVideosUseCase>(),
        getLikedVideosUseCase: gh<_i807.GetLikedVideosUseCase>(),
        getFavoriteVideosUseCase: gh<_i323.GetFavoriteVideosUseCase>(),
        searchVideosUseCase: gh<_i103.SearchVideosUseCase>(),
        getVideoDetailUseCase: gh<_i109.GetVideoDetailUseCase>(),
        videoActionBus: gh<_i750.VideoActionBus>(),
      ),
    );
    gh.factory<_i187.ProfileFavoritesVideoFeedBloc>(
      () => _i187.ProfileFavoritesVideoFeedBloc(
        getRecommendedVideos: gh<_i965.GetRecommendedVideos>(),
        getFollowingVideos: gh<_i585.GetFollowingVideos>(),
        getFriendsVideos: gh<_i864.GetFriendsVideos>(),
        getUserVideosUseCase: gh<_i994.GetUserVideosUseCase>(),
        getMyVideosUseCase: gh<_i89.GetMyVideosUseCase>(),
        getLikedVideosUseCase: gh<_i807.GetLikedVideosUseCase>(),
        getFavoriteVideosUseCase: gh<_i323.GetFavoriteVideosUseCase>(),
        searchVideosUseCase: gh<_i103.SearchVideosUseCase>(),
        getVideoDetailUseCase: gh<_i109.GetVideoDetailUseCase>(),
        videoActionBus: gh<_i750.VideoActionBus>(),
      ),
    );
    gh.factory<_i187.ProfileLikesVideoFeedBloc>(
      () => _i187.ProfileLikesVideoFeedBloc(
        getRecommendedVideos: gh<_i965.GetRecommendedVideos>(),
        getFollowingVideos: gh<_i585.GetFollowingVideos>(),
        getFriendsVideos: gh<_i864.GetFriendsVideos>(),
        getUserVideosUseCase: gh<_i994.GetUserVideosUseCase>(),
        getMyVideosUseCase: gh<_i89.GetMyVideosUseCase>(),
        getLikedVideosUseCase: gh<_i807.GetLikedVideosUseCase>(),
        getFavoriteVideosUseCase: gh<_i323.GetFavoriteVideosUseCase>(),
        searchVideosUseCase: gh<_i103.SearchVideosUseCase>(),
        getVideoDetailUseCase: gh<_i109.GetVideoDetailUseCase>(),
        videoActionBus: gh<_i750.VideoActionBus>(),
      ),
    );
    gh.factory<_i380.UserProfileMeVideoFeedBloc>(
      () => _i380.UserProfileMeVideoFeedBloc(
        getRecommendedVideos: gh<_i965.GetRecommendedVideos>(),
        getFollowingVideos: gh<_i585.GetFollowingVideos>(),
        getFriendsVideos: gh<_i864.GetFriendsVideos>(),
        getUserVideosUseCase: gh<_i994.GetUserVideosUseCase>(),
        getMyVideosUseCase: gh<_i89.GetMyVideosUseCase>(),
        getLikedVideosUseCase: gh<_i807.GetLikedVideosUseCase>(),
        getFavoriteVideosUseCase: gh<_i323.GetFavoriteVideosUseCase>(),
        searchVideosUseCase: gh<_i103.SearchVideosUseCase>(),
        getVideoDetailUseCase: gh<_i109.GetVideoDetailUseCase>(),
        videoActionBus: gh<_i750.VideoActionBus>(),
      ),
    );
    gh.factory<_i380.UserProfileFavoritesVideoFeedBloc>(
      () => _i380.UserProfileFavoritesVideoFeedBloc(
        getRecommendedVideos: gh<_i965.GetRecommendedVideos>(),
        getFollowingVideos: gh<_i585.GetFollowingVideos>(),
        getFriendsVideos: gh<_i864.GetFriendsVideos>(),
        getUserVideosUseCase: gh<_i994.GetUserVideosUseCase>(),
        getMyVideosUseCase: gh<_i89.GetMyVideosUseCase>(),
        getLikedVideosUseCase: gh<_i807.GetLikedVideosUseCase>(),
        getFavoriteVideosUseCase: gh<_i323.GetFavoriteVideosUseCase>(),
        searchVideosUseCase: gh<_i103.SearchVideosUseCase>(),
        getVideoDetailUseCase: gh<_i109.GetVideoDetailUseCase>(),
        videoActionBus: gh<_i750.VideoActionBus>(),
      ),
    );
    gh.factory<_i380.UserProfileLikesVideoFeedBloc>(
      () => _i380.UserProfileLikesVideoFeedBloc(
        getRecommendedVideos: gh<_i965.GetRecommendedVideos>(),
        getFollowingVideos: gh<_i585.GetFollowingVideos>(),
        getFriendsVideos: gh<_i864.GetFriendsVideos>(),
        getUserVideosUseCase: gh<_i994.GetUserVideosUseCase>(),
        getMyVideosUseCase: gh<_i89.GetMyVideosUseCase>(),
        getLikedVideosUseCase: gh<_i807.GetLikedVideosUseCase>(),
        getFavoriteVideosUseCase: gh<_i323.GetFavoriteVideosUseCase>(),
        searchVideosUseCase: gh<_i103.SearchVideosUseCase>(),
        getVideoDetailUseCase: gh<_i109.GetVideoDetailUseCase>(),
        videoActionBus: gh<_i750.VideoActionBus>(),
      ),
    );
    gh.factory<_i1040.VideoFeedBloc>(
      () => _i1040.VideoFeedBloc(
        getRecommendedVideos: gh<_i965.GetRecommendedVideos>(),
        getFollowingVideos: gh<_i585.GetFollowingVideos>(),
        getFriendsVideos: gh<_i864.GetFriendsVideos>(),
        getUserVideosUseCase: gh<_i994.GetUserVideosUseCase>(),
        getMyVideosUseCase: gh<_i89.GetMyVideosUseCase>(),
        getLikedVideosUseCase: gh<_i807.GetLikedVideosUseCase>(),
        getFavoriteVideosUseCase: gh<_i323.GetFavoriteVideosUseCase>(),
        searchVideosUseCase: gh<_i103.SearchVideosUseCase>(),
        getVideoDetailUseCase: gh<_i109.GetVideoDetailUseCase>(),
        videoActionBus: gh<_i750.VideoActionBus>(),
      ),
    );
    gh.factoryParam<_i385.ChatBloc, _i663.ConversationEntity?, dynamic>(
      (initialConversation, _) => _i385.ChatBloc(
        gh<_i271.GetChatHistoryUseCase>(),
        gh<_i558.SendMessageUseCase>(),
        gh<_i662.DeleteChatMessageUseCase>(),
        gh<_i624.CreateOrGetConversationUseCase>(),
        gh<_i722.ChatLocalDataSource>(),
        gh<_i1005.WatchMessagesUseCase>(),
        gh<_i0.MarkConversationAsReadUseCase>(),
        gh<_i994.MarkMessageAsReadUseCase>(),
        gh<_i992.AuthLocalDataSource>(),
        gh<_i948.FileRemoteDataSource>(),
        initialConversation,
      ),
    );
    return this;
  }
}

class _$HttpClientModule extends _i1069.HttpClientModule {}

class _$StorageModule extends _i371.StorageModule {}

class _$CreatorModule extends _i539.CreatorModule {}
