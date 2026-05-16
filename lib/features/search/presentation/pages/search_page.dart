import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/search/presentation/bloc/search_bloc.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<SearchBloc>()..add(const SearchEvent.loadInitialData()),
      child: const _SearchView(),
    );
  }
}

class _SearchView extends StatefulWidget {
  const _SearchView();

  @override
  State<_SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<_SearchView> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  Timer? _debounce;
  bool _showAllHistory = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    if (value.trim().isEmpty) {
      context.read<SearchBloc>().add(
        const SearchEvent.getSuggestions(keyword: ''),
      );
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 300), () {
      context.read<SearchBloc>().add(
        SearchEvent.getSuggestions(keyword: value.trim()),
      );
    });
  }

  void _submitSearch(String keyword) {
    if (keyword.trim().isEmpty) return;
    _focusNode.unfocus();
    context.push('/search/results?q=${Uri.encodeComponent(keyword.trim())}');
  }

  void _onKeywordTap(String keyword) {
    _controller.text = keyword;
    _onQueryChanged(keyword);
    _submitSearch(keyword);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: isDark
            ? AppColors.darkBackground
            : AppColors.lightBackground,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? AppColors.white : AppColors.black,
          ),
          onPressed: () => context.pop(),
        ),
        title: TextField(
          controller: _controller,
          focusNode: _focusNode,
          onChanged: _onQueryChanged,
          onSubmitted: _submitSearch,
          style: TextStyle(
            fontSize: 15.sp,
            color: isDark ? AppColors.white : AppColors.black,
          ),
          decoration: InputDecoration(
            hintText: '搜索',
            hintStyle: TextStyle(
              color: isDark
                  ? AppColors.white.withValues(alpha: 0.4)
                  : AppColors.black.withValues(alpha: 0.4),
            ),
            border: InputBorder.none,
            suffixIcon: ValueListenableBuilder(
              valueListenable: _controller,
              builder: (_, value, _) {
                if (value.text.isEmpty) return const SizedBox.shrink();
                return IconButton(
                  icon: Icon(
                    Icons.clear,
                    size: 20.sp,
                    color: isDark
                        ? AppColors.white.withValues(alpha: 0.5)
                        : AppColors.black.withValues(alpha: 0.5),
                  ),
                  onPressed: () {
                    _controller.clear();
                    _onQueryChanged('');
                  },
                );
              },
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              final q = _controller.text.trim();
              if (q.isNotEmpty) {
                _submitSearch(q);
              } else {
                context.pop();
              }
            },
            child: Text(
              '搜索',
              style: TextStyle(
                color: AppColors.lightSecondary,
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: _controller,
        builder: (context, textValue, _) {
          return BlocBuilder<SearchBloc, SearchState>(
            builder: (context, state) {
              final showSuggestions = textValue.text.trim().isNotEmpty;

              if (showSuggestions) {
                return _SuggestionsList(
                  suggestions: state.suggestions,
                  isLoading: state.isSuggestionsLoading,
                  onTap: _submitSearch,
                  isDark: isDark,
                );
              }

              return _InitialContent(
                hotSearches: state.hotSearches,
                searchHistory: state.searchHistory,
                showAllHistory: _showAllHistory,
                onToggleHistory: () {
                  setState(() {
                    _showAllHistory = !_showAllHistory;
                  });
                },
                onKeywordTap: _onKeywordTap,
                onClearHistory: () {
                  context.read<SearchBloc>().add(
                    const SearchEvent.clearHistory(),
                  );
                },
                isDark: isDark,
              );
            },
          );
        },
      ),
    );
  }
}

class _SuggestionsList extends StatelessWidget {
  final List<String> suggestions;
  final bool isLoading;
  final Function(String) onTap;
  final bool isDark;

  const _SuggestionsList({
    required this.suggestions,
    required this.isLoading,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (suggestions.isEmpty) {
      return Center(
        child: Text(
          '暂无搜索建议',
          style: TextStyle(
            fontSize: 14.sp,
            color: isDark
                ? AppColors.white.withValues(alpha: 0.5)
                : AppColors.black.withValues(alpha: 0.5),
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final suggestion = suggestions[index];
        return InkWell(
          onTap: () => onTap(suggestion),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  size: 20.sp,
                  color: isDark
                      ? AppColors.white.withValues(alpha: 0.5)
                      : AppColors.black.withValues(alpha: 0.5),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    suggestion,
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: isDark ? AppColors.white : AppColors.black,
                    ),
                  ),
                ),
                Icon(
                  Icons.north_west,
                  size: 16.sp,
                  color: isDark
                      ? AppColors.white.withValues(alpha: 0.3)
                      : AppColors.black.withValues(alpha: 0.3),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _InitialContent extends StatelessWidget {
  final List hotSearches;
  final List searchHistory;
  final bool showAllHistory;
  final VoidCallback onToggleHistory;
  final Function(String) onKeywordTap;
  final VoidCallback onClearHistory;
  final bool isDark;

  const _InitialContent({
    required this.hotSearches,
    required this.searchHistory,
    required this.showAllHistory,
    required this.onToggleHistory,
    required this.onKeywordTap,
    required this.onClearHistory,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: [
        if (searchHistory.isNotEmpty) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '搜索历史',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppColors.white : AppColors.black,
                ),
              ),
              GestureDetector(
                onTap: onClearHistory,
                child: Icon(
                  Icons.delete_outline,
                  size: 20.sp,
                  color: isDark
                      ? AppColors.white.withValues(alpha: 0.5)
                      : AppColors.black.withValues(alpha: 0.4),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ...List.generate(
            showAllHistory
                ? searchHistory.length
                : (searchHistory.length > 3 ? 3 : searchHistory.length),
            (index) => _HistoryItem(
              keyword: searchHistory[index].keyword,
              onTap: () => onKeywordTap(searchHistory[index].keyword),
              onDelete: onClearHistory,
              isDark: isDark,
            ),
          ),
          if (searchHistory.length > 3)
            GestureDetector(
              onTap: onToggleHistory,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                child: Center(
                  child: Text(
                    showAllHistory ? '收起' : '查看更多历史',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: isDark
                          ? AppColors.white.withValues(alpha: 0.6)
                          : AppColors.black.withValues(alpha: 0.6),
                    ),
                  ),
                ),
              ),
            ),
          SizedBox(height: 20.h),
        ],
        if (hotSearches.isNotEmpty) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '近期热榜',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppColors.white : AppColors.black,
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.read<SearchBloc>().add(
                    const SearchEvent.loadInitialData(),
                  );
                },
                child: Row(
                  children: [
                    Icon(
                      Icons.refresh,
                      size: 16.sp,
                      color: isDark
                          ? AppColors.white.withValues(alpha: 0.5)
                          : AppColors.black.withValues(alpha: 0.4),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '换一换',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: isDark
                            ? AppColors.white.withValues(alpha: 0.5)
                            : AppColors.black.withValues(alpha: 0.4),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ...List.generate(
            hotSearches.length,
            (index) => _HotSearchItem(
              rank: index + 1,
              keyword: hotSearches[index].keyword,
              onTap: () => onKeywordTap(hotSearches[index].keyword),
              isDark: isDark,
            ),
          ),
        ],
      ],
    );
  }
}

class _HistoryItem extends StatelessWidget {
  final String keyword;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final bool isDark;

  const _HistoryItem({
    required this.keyword,
    required this.onTap,
    required this.onDelete,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          children: [
            Icon(
              Icons.history,
              size: 18.sp,
              color: isDark
                  ? AppColors.white.withValues(alpha: 0.4)
                  : AppColors.black.withValues(alpha: 0.4),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                keyword,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: isDark ? AppColors.white : AppColors.black,
                ),
              ),
            ),
            GestureDetector(
              onTap: onDelete,
              child: Icon(
                Icons.close,
                size: 16.sp,
                color: isDark
                    ? AppColors.white.withValues(alpha: 0.3)
                    : AppColors.black.withValues(alpha: 0.3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HotSearchItem extends StatelessWidget {
  final int rank;
  final String keyword;
  final VoidCallback onTap;
  final bool isDark;

  const _HotSearchItem({
    required this.rank,
    required this.keyword,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final isTop3 = rank <= 3;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          children: [
            SizedBox(
              width: 20.w,
              child: Text(
                '$rank',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: isTop3 ? FontWeight.bold : FontWeight.normal,
                  color: isTop3
                      ? AppColors.lightSecondary
                      : (isDark
                            ? AppColors.white.withValues(alpha: 0.6)
                            : AppColors.black.withValues(alpha: 0.6)),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                keyword,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: isTop3 ? FontWeight.w500 : FontWeight.normal,
                  color: isDark ? AppColors.white : AppColors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
