import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:remixicon/remixicon.dart';

class SettingPage extends StatelessWidget {
  final UserEntity user;

  const SettingPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Remix.arrow_left_s_line,
            color: Colors.black,
            size: 28,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          '设置',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          final current = state.user ?? user;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('隐私设置'),
                _buildPrivacyGroup(context, current),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 8.h),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.black54,
          fontSize: 13.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildPrivacyGroup(BuildContext context, UserEntity user) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          _buildSwitchTile(
            label: '公开我的收藏',
            subtitle: '关闭后他人将看不到你的收藏列表',
            value: user.showFavorites,
            onChanged: (v) => context.read<ProfileBloc>().add(
              ProfileEvent.updatePrivacy(showFavorites: v),
            ),
          ),
          _divider(),
          _buildSwitchTile(
            label: '公开我的喜欢',
            subtitle: '关闭后他人将看不到你点赞的视频',
            value: user.showLikes,
            onChanged: (v) => context.read<ProfileBloc>().add(
              ProfileEvent.updatePrivacy(showLikes: v),
            ),
          ),
          _divider(),
          _buildSwitchTile(
            label: '公开我的关注列表',
            subtitle: '关闭后他人将看不到你关注了谁',
            value: user.showFollowing,
            onChanged: (v) => context.read<ProfileBloc>().add(
              ProfileEvent.updatePrivacy(showFollowing: v),
            ),
          ),
          _divider(),
          _buildSwitchTile(
            label: '公开我的粉丝列表',
            subtitle: '关闭后他人将看不到关注你的人',
            value: user.showFollowers,
            onChanged: (v) => context.read<ProfileBloc>().add(
              ProfileEvent.updatePrivacy(showFollowers: v),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required String label,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.black45, fontSize: 12.sp),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.white,
            activeTrackColor: const Color(0xFFFF3B5C),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Divider(
    height: 1,
    thickness: 0.5,
    indent: 16.w,
    endIndent: 16.w,
    color: Colors.black12,
  );
}
