import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/search/data/models/hashtag_model.dart';
import 'package:microvibe/features/search/data/models/hot_search_model.dart';
import 'package:microvibe/features/search/data/models/search_history_model.dart';
import 'package:microvibe/features/search/data/models/search_response_model.dart';
import 'package:microvibe/features/search/data/models/search_suggestions_model.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';

/// Abstract interface for remote search data source
/// 使用 Task<Either<Failure, T>> 以支持函数式编程范式
abstract class SearchRemoteDataSource {
  /// 综合搜索
  Task<Either<Failure, SearchResponseModel>> searchAll({
    required String keyword,
    required String type,
    required int page,
    required int pageSize,
  });

  /// 搜索视频
  Task<Either<Failure, PageData<VideoModel>>> searchVideos({
    required String keyword,
    required int page,
    required int pageSize,
  });

  /// 搜索用户
  Task<Either<Failure, PageData<UserModel>>> searchUsers({
    required String keyword,
    required int page,
    required int pageSize,
  });

  /// 搜索话题标签
  Task<Either<Failure, PageData<HashtagModel>>> searchHashtags({
    required String keyword,
    required int page,
    required int pageSize,
  });

  /// 获取热搜列表
  Task<Either<Failure, List<HotSearchModel>>> getHotSearches();

  /// 获取搜索建议
  Task<Either<Failure, SearchSuggestionsModel>> getSearchSuggestions({
    required String keyword,
  });

  /// 获取搜索历史
  Task<Either<Failure, List<SearchHistoryModel>>> getSearchHistory();

  /// 清空搜索历史
  Task<Either<Failure, void>> clearSearchHistory();
}
