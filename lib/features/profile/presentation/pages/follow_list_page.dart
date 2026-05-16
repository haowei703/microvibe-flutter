import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/features/social/domain/entities/user_follow_entity.dart';
import 'package:microvibe/features/social/presentation/bloc/follow_list_bloc.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:remixicon/remixicon.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

/// 关注/粉丝列表页面
class FollowListPage extends StatelessWidget {
  final String title;
  final int userId;
  final int initialTab; // 0: 关注, 1: 粉丝

  const FollowListPage({
    super.key,
    required this.userId,
    this.initialTab = 0,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // 关注列表 BLoC
        BlocProvider<FollowingListBloc>(
          create: (context) => getIt<FollowingListBloc>(),
        ),
        // 粉丝列表 BLoC
        BlocProvider<FollowersListBloc>(
          create: (context) => getIt<FollowersListBloc>(),
        ),
      ],
      child: _FollowListView(
        title: title,
        userId: userId,
        initialTab: initialTab,
      ),
    );
  }
}

class _FollowListView extends StatefulWidget {
  final String title;
  final int userId;
  final int initialTab;

  const _FollowListView({
    required this.userId,
    required this.initialTab,
    required this.title,
  });

  @override
  State<_FollowListView> createState() => _FollowListViewState();
}

class _FollowListViewState extends State<_FollowListView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Set<int> _loadedTabs = {}; // 记录已加载过的 tab

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTab,
    );

    // 加载初始 tab
    _loadTabIfNeeded(widget.initialTab);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// 根据 tab index 获取对应的 BLoC
  FollowListBloc _getBlocForTab(int index) {
    return switch (index) {
      0 => context.read<FollowingListBloc>(),
      1 => context.read<FollowersListBloc>(),
      _ => context.read<FollowingListBloc>(),
    };
  }

  /// 惰性加载：只在首次切换到 tab 时加载数据
  void _loadTabIfNeeded(int index) {
    if (_loadedTabs.contains(index)) return;

    _loadedTabs.add(index);
    final bloc = _getBlocForTab(index);
    final type = index == 0
        ? FollowListType.following
        : FollowListType.followers;

    bloc.add(
      FollowListEvent.loadList(userId: widget.userId, type: type, page: 1),
    );
  }

  /// 处理 tab 切换
  void _handleTabSwitch(int index) {
    _loadTabIfNeeded(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Remix.arrow_left_line, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: Text(
          widget.title,
          style: AppTextStyles.titleLarge.copyWith(color: Colors.white),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          onTap: _handleTabSwitch,
          indicatorColor: AppColors.secondary,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white38,
          tabs: const [
            Tab(text: '关注'),
            Tab(text: '粉丝'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildFollowingList(), _buildFollowersList()],
      ),
    );
  }

  Widget _buildFollowingList() {
    return BlocBuilder<FollowingListBloc, FollowListState>(
      builder: (context, state) {
        return _buildUserList(
          state: state,
          onLoadMore: () {
            final currentPage = state.pagingState.keys?.lastOrNull ?? 1;
            context.read<FollowingListBloc>().add(
              FollowListEvent.loadList(
                userId: widget.userId,
                type: FollowListType.following,
                page: currentPage,
              ),
            );
          },
          onToggleFollow: (userId, isFollow) {
            context.read<FollowingListBloc>().add(
              FollowListEvent.toggleFollow(userId: userId, isFollow: isFollow),
            );
          },
        );
      },
    );
  }

  Widget _buildFollowersList() {
    return BlocBuilder<FollowersListBloc, FollowListState>(
      builder: (context, state) {
        return _buildUserList(
          state: state,
          onLoadMore: () {
            final currentPage = state.pagingState.keys?.lastOrNull ?? 1;
            context.read<FollowersListBloc>().add(
              FollowListEvent.loadList(
                userId: widget.userId,
                type: FollowListType.followers,
                page: currentPage,
              ),
            );
          },
          onToggleFollow: (userId, isFollow) {
            context.read<FollowersListBloc>().add(
              FollowListEvent.toggleFollow(userId: userId, isFollow: isFollow),
            );
          },
        );
      },
    );
  }

  Widget _buildUserList({
    required FollowListState state,
    required VoidCallback onLoadMore,
    required Function(int userId, bool isFollow) onToggleFollow,
  }) {
    // 显示加载动画（仅在无数据且正在加载时）
    if (state.pagingState.isLoading &&
        (state.pagingState.items == null || state.pagingState.items!.isEmpty)) {
      return const Center(child: CircularProgressIndicator());
    }

    // 显示错误
    if (state.pagingState.error != null &&
        (state.pagingState.items == null || state.pagingState.items!.isEmpty)) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              state.pagingState.error.toString(),
              style: const TextStyle(color: Colors.white70),
            ),
            SizedBox(height: 16.h),
            ElevatedButton(onPressed: onLoadMore, child: const Text('重试')),
          ],
        ),
      );
    }

    final items = state.pagingState.items ?? [];

    // 空状态
    if (items.isEmpty) {
      return Center(
        child: Text(
          '暂无数据',
          style: TextStyle(color: Colors.white70, fontSize: 14.sp),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        onLoadMore();
      },
      child: ListView.builder(
        itemCount: items.length + (state.pagingState.hasNextPage ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == items.length) {
            // 加载更多指示器
            if (state.pagingState.isLoading) {
              return Padding(
                padding: EdgeInsets.all(16.h),
                child: const Center(child: CircularProgressIndicator()),
              );
            } else {
              // 触发加载更多
              Future.microtask(onLoadMore);
              return const SizedBox.shrink();
            }
          }

          final user = items[index];
          return _UserListItem(user: user, onToggleFollow: onToggleFollow);
        },
      ),
    );
  }
}

class _UserListItem extends StatelessWidget {
  final UserFollowEntity user;
  final Function(int userId, bool isFollow) onToggleFollow;

  const _UserListItem({required this.user, required this.onToggleFollow});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        final currentUserId = authState.maybeWhen(
          authenticated: (me) => me.id,
          orElse: () => null,
        );
        final isMe = currentUserId == user.id;

        return InkWell(
          onTap: () {
            if (isMe) {
              // 如果是自己，跳转到 ProfilePage（使用 go 避免路由树限制）
              context.go(RoutePaths.profile.path);
            } else {
              // 否则跳转到 UserProfilePage
              context.pushNamed(
                RoutePaths.userProfile.name,
                pathParameters: {'userId': '${user.id}'},
              );
            }
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              children: [
                UserAvatar(avatarUrl: user.avatar, size: 48),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.nickname,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (user.introduction?.isNotEmpty == true) ...[
                        SizedBox(height: 4.h),
                        Text(
                          user.introduction!,
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 12.sp,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                if (isMe)
                  Icon(
                    Remix.arrow_right_s_line,
                    color: Colors.white38,
                    size: 24.sp,
                  )
                else
                  _FollowButton(
                    isFollowed: user.isFollowed,
                    onPressed: () => onToggleFollow(user.id, !user.isFollowed),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FollowButton extends StatelessWidget {
  final bool isFollowed;
  final VoidCallback onPressed;

  const _FollowButton({required this.isFollowed, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80.w,
      height: 32.h,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: isFollowed
              ? Colors.transparent
              : AppColors.secondary,
          side: BorderSide(
            color: isFollowed ? Colors.white38 : AppColors.secondary,
            width: 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4.r),
          ),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          isFollowed ? '已关注' : '关注',
          style: TextStyle(color: Colors.white, fontSize: 13.sp),
        ),
      ),
    );
  }
}
