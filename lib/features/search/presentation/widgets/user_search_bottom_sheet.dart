import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/search/presentation/bloc/user_search_bloc.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:remixicon/remixicon.dart';

class UserSearchBottomSheet extends StatelessWidget {
  const UserSearchBottomSheet({super.key});

  /// Shows the bottom sheet and returns the selected UserEntity
  static Future<UserEntity?> show(BuildContext context) {
    return showModalBottomSheet<UserEntity>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider(
        create: (context) => getIt<UserSearchBloc>(),
        child: const UserSearchBottomSheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const _UserSearchBottomSheetView();
  }
}

class _UserSearchBottomSheetView extends StatefulWidget {
  const _UserSearchBottomSheetView();

  @override
  State<_UserSearchBottomSheetView> createState() =>
      _UserSearchBottomSheetViewState();
}

class _UserSearchBottomSheetViewState
    extends State<_UserSearchBottomSheetView> {
  final TextEditingController _searchController = TextEditingController();

  Timer? _debounce;
  String _currentKeyword = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    // Initial fetch
    context.read<UserSearchBloc>().add(
      const UserSearchEvent.search(keyword: ''),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (_currentKeyword != _searchController.text) {
        _currentKeyword = _searchController.text;
        context.read<UserSearchBloc>().add(
          UserSearchEvent.search(keyword: _currentKeyword),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.8,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        // Attach scroll listener for pagination
        scrollController.addListener(() {
          if (scrollController.position.pixels >=
              scrollController.position.maxScrollExtent - 200) {
            context.read<UserSearchBloc>().add(
              const UserSearchEvent.loadNextPage(),
            );
          }
        });

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
          ),
          child: Column(
            children: [
              // Drag handle top
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 10.h, bottom: 8.h),
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              // Title
              Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: Text(
                  '添加用户',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              // Search input
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  height: 36.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: '搜索用户',
                      hintStyle: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 14.sp,
                      ),
                      prefixIcon: Icon(
                        Remix.search_2_line,
                        size: 18.sp,
                        color: Colors.grey.shade500,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                      isDense: true,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              // User list
              Expanded(
                child: BlocBuilder<UserSearchBloc, UserSearchState>(
                  builder: (context, state) {
                    if (state.users.isEmpty && state.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state.users.isEmpty && !state.isLoading) {
                      return Center(
                        child: Text(
                          state.errorMessage ?? '未找到用户',
                          style: const TextStyle(color: Colors.black38),
                        ),
                      );
                    }

                    return ListView.builder(
                      controller: scrollController,
                      itemCount: state.users.length + (state.isLoading ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index >= state.users.length) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        return _buildUserItem(state.users[index]);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildUserItem(UserEntity user) {
    final displayName = user.nickname?.isNotEmpty == true
        ? user.nickname!
        : user.username;

    return InkWell(
      onTap: () => Navigator.of(context).pop(user),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          children: [
            UserAvatar(avatarUrl: user.avatar, size: 48),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                displayName,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(user);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF0050), // Douyin Red
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                '添加',
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
