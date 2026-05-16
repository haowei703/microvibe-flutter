import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/search/domain/entities/hashtag_entity.dart';
import 'package:microvibe/features/search/domain/entities/hot_search_entity.dart';
import 'package:microvibe/features/search/domain/entities/search_history_entity.dart';
import 'package:microvibe/features/search/domain/entities/search_response_entity.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';

abstract class SearchRepository {
  Task<Either<Failure, SearchResponseEntity>> searchAll({
    required String keyword,
    required String type,
    required int page,
    required int pageSize,
  });

  Task<Either<Failure, PageData<VideoEntity>>> searchVideos({
    required String keyword,
    required int page,
    required int pageSize,
  });

  Task<Either<Failure, PageData<UserEntity>>> searchUsers({
    required String keyword,
    required int page,
    required int pageSize,
  });

  Task<Either<Failure, PageData<HashtagEntity>>> searchHashtags({
    required String keyword,
    required int page,
    required int pageSize,
  });

  Task<Either<Failure, List<HotSearchEntity>>> getHotSearches();

  Task<Either<Failure, List<String>>> getSearchSuggestions(String keyword);

  Task<Either<Failure, List<SearchHistoryEntity>>> getSearchHistory();

  Task<Either<Failure, void>> clearSearchHistory();
}
