import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/search/domain/usecases/search_users_usecase.dart';
import 'package:microvibe/features/search/domain/usecases/search_params.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'dart:async';

class UserSearchDialog extends StatefulWidget {
  const UserSearchDialog({super.key});

  @override
  State<UserSearchDialog> createState() => _UserSearchDialogState();
}

class _UserSearchDialogState extends State<UserSearchDialog> {
  final _controller = TextEditingController();
  final _useCase = getIt<SearchUsersUseCase>();
  List<UserEntity> _results = [];
  bool _loading = false;
  Timer? _debounce;

  @override
  void dispose() {
    _controller.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    if (query.trim().isEmpty) {
      setState(() => _results = []);
      return;
    }
    _debounce = Timer(
      const Duration(milliseconds: 300),
      () => _search(query.trim()),
    );
  }

  Future<void> _search(String keyword) async {
    setState(() => _loading = true);
    final result = await _useCase(
      SearchPageParams(keyword: keyword, page: 1, pageSize: 30),
    ).run();
    result.fold(
      (_) => setState(() {
        _loading = false;
        _results = [];
      }),
      (page) => setState(() {
        _loading = false;
        _results = page.list;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '搜索用户',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 12.h),
            TextField(
              controller: _controller,
              autofocus: true,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: '输入用户名搜索',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 10.h),
              ),
            ),
            SizedBox(height: 12.h),
            if (_loading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (_results.isNotEmpty)
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 0.5.sh),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: _results.length,
                  separatorBuilder: (_, _) =>
                      Divider(height: 1, color: Colors.grey.shade200),
                  itemBuilder: (_, i) {
                    final user = _results[i];
                    return ListTile(
                      leading: UserAvatar(avatarUrl: user.avatar, size: 40),
                      title: Text(
                        user.nickname ?? user.username,
                        style: const TextStyle(fontSize: 14),
                      ),
                      subtitle: Text(
                        '@${user.username}',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      onTap: () => Navigator.of(context).pop(user),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
