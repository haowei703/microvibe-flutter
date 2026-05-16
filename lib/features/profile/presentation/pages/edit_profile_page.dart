import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:microvibe/shared/widgets/loaders/loading_overlay.dart';
import 'package:microvibe/core/utils/image_utils.dart';
import 'package:microvibe/shared/widgets/text/mention_text.dart';
import 'package:remixicon/remixicon.dart';
import 'package:intl/intl.dart';

class EditProfilePage extends StatefulWidget {
  final UserEntity user;

  const EditProfilePage({super.key, required this.user});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _nicknameController;
  late TextEditingController _bioController;

  @override
  void initState() {
    super.initState();
    _nicknameController = TextEditingController(text: widget.user.nickname);
    _bioController = TextEditingController(text: widget.user.bio);
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _updateField({
    String? nickname,
    String? bio,
    int? gender,
    DateTime? birthdate,
    String? province,
    String? city,
  }) {
    LoadingOverlay.show(context);
    context.read<ProfileBloc>().add(
      ProfileEvent.updateProfile(
        nickname: nickname,
        bio: bio,
        gender: gender,
        birthdate: birthdate,
        province: province,
        city: city,
      ),
    );
  }

  Future<void> _selectGender(UserEntity user) async {
    final result = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) => _GenderPickerSheet(initialGender: user.gender),
    );
    if (result != null) {
      _updateField(gender: result);
    }
  }

  Future<void> _selectBirthdate(UserEntity user) async {
    DateTime? selectedDate;
    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) => _BirthdatePickerSheet(
        initialDate: user.birthdate ?? DateTime(2000),
        onDateChanged: (date) {
          selectedDate = date;
        },
      ),
    );
    if (selectedDate != null) {
      _updateField(birthdate: selectedDate);
    }
  }

  Future<void> _selectLocation() async {
    final result = await context.push<Map<String, String>>(
      RoutePaths.selectProvince.path,
    );
    if (result != null) {
      _updateField(province: result['province'], city: result['city']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        final user = state.user ?? widget.user;

        return BlocListener<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state.status == ProfileStatus.success ||
                state.status == ProfileStatus.failure) {
              LoadingOverlay.dismiss();
            }
            if (state.status == ProfileStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage ?? '更新失败')),
              );
            }
          },
          child: Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeaderSection(user),
                  SizedBox(height: 42.h),
                  _buildListTile(
                    label: '名字',
                    value: user.nickname?.isEmpty ?? true
                        ? '暂不设置'
                        : user.nickname!,
                    onTap: () {
                      _nicknameController.text = user.nickname ?? '';
                      _showTextEditDialog(
                        title: '名字',
                        controller: _nicknameController,
                        maxLength: 20,
                        onSave: (value) => _updateField(nickname: value),
                      );
                    },
                  ),
                  _buildListTile(
                    label: '简介',
                    value: user.bio?.isEmpty ?? true ? '暂不设置' : user.bio!,
                    valueWidget: user.bio?.isEmpty ?? true
                        ? null
                        : MentionText(
                            text: user.bio!,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 5,
                            overflow: TextOverflow.ellipsis,
                          ),
                    onTap: () {
                      // EditBioPage 保存后会更新 AuthBloc，
                      // ProfileBloc 通过订阅 AuthBloc 自动同步
                      context.pushNamed(
                        RoutePaths.editBio.name,
                        extra: user.bio,
                      );
                    },
                  ),
                  _buildListTile(
                    label: '性别',
                    value: _getGenderText(user.gender),
                    onTap: () => _selectGender(user),
                  ),
                  _buildListTile(
                    label: '生日',
                    value: user.birthdate != null
                        ? DateFormat('yyyy-MM-dd').format(user.birthdate!)
                        : '暂不设置',
                    onTap: () => _selectBirthdate(user),
                  ),
                  _buildListTile(
                    label: '所在地',
                    value: user.province != null && user.city != null
                        ? '${user.province}·${user.city}'
                        : '暂不设置',
                    onTap: _selectLocation,
                  ),
                  _buildListTile(
                    label: '用户名',
                    value: user.username,
                    onTap: null,
                    showArrow: true,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeaderSection(UserEntity user) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // 1. Background Section
        GestureDetector(
          onTap: () {
            context.read<ProfileBloc>().add(
              const ProfileEvent.updateBackgroundImage(),
            );
          },
          child: Container(
            height: 160.h,
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.grey[200]),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (user.backgroundImage != null &&
                    user.backgroundImage!.isNotEmpty)
                  ImageUtils.networkImage(
                    user.backgroundImage!,
                    fit: BoxFit.cover,
                  )
                else
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade200, Colors.purple.shade200],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                // Custom App Bar Style inside Background
                Positioned(
                  top: ScreenUtil().statusBarHeight,
                  left: 0,
                  right: 0,
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Remix.arrow_left_s_line,
                          color: Colors.white,
                          size: 28,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Spacer(),
                      // Change Background Badge
                      Container(
                        margin: EdgeInsets.only(right: 16.w),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Remix.camera_line,
                              color: Colors.white,
                              size: 16.sp,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              '更换背景',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // 2. Avatar Section (Layered)
        Positioned(
          bottom: -40.h,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  context.read<ProfileBloc>().add(
                    const ProfileEvent.updateAvatar(),
                  );
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    UserAvatar(
                      avatarUrl: user.avatar,
                      size: 100,
                      showShadow: true,
                    ),
                    Container(
                      width: 100.r,
                      height: 100.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withValues(alpha: 0.3),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Remix.camera_fill,
                            color: Colors.white,
                            size: 24.sp,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            '更换头像',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildListTile({
    required String label,
    required String value,
    required VoidCallback? onTap,
    bool showArrow = true,
    Color? valueColor,
    Widget? valueWidget,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Color(0xFFF9F9F9), width: 1),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 90.w,
              child: Text(
                label,
                style: const TextStyle(color: Colors.black87, fontSize: 16),
              ),
            ),
            Expanded(
              child:
                  valueWidget ??
                  Text(
                    value,
                    style: TextStyle(
                      color:
                          valueColor ??
                          ((value == '未设置' || value == '暂不设置')
                              ? Colors.grey
                              : Colors.black),
                      fontSize: 16,
                      fontWeight: (value == '未设置' || value == '暂不设置')
                          ? FontWeight.normal
                          : FontWeight.w600,
                    ),
                    textAlign: TextAlign.left,
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                  ),
            ),
            if (showArrow) ...[
              SizedBox(width: 8.w),
              Icon(
                Remix.arrow_right_s_line,
                color: Colors.grey.withValues(alpha: 0.5),
                size: 24.sp,
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _getGenderText(int? gender) {
    switch (gender) {
      case 1:
        return '男';
      case 2:
        return '女';
      default:
        return '暂不设置';
    }
  }

  Future<void> _showTextEditDialog({
    required String title,
    required TextEditingController controller,
    required int maxLength,
    int maxLines = 1,
    required Function(String) onSave,
  }) async {
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          maxLength: maxLength,
          maxLines: maxLines,
          autofocus: true,
          decoration: InputDecoration(
            hintText: '请输入$title',
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context, controller.text.trim());
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
    if (result != null) {
      onSave(result);
    }
  }
}

class _GenderPickerSheet extends StatelessWidget {
  final int? initialGender;

  const _GenderPickerSheet({this.initialGender});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250.h,
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Column(
        children: [
          Text(
            '选择性别',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 16.h),
          _buildOption(context, 1, '男'),
          _buildOption(context, 2, '女'),
          _buildOption(context, 0, '暂不设置'),
        ],
      ),
    );
  }

  Widget _buildOption(BuildContext context, int value, String label) {
    final isSelected = initialGender == value;
    return InkWell(
      onTap: () => Navigator.pop(context, value),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.lightSecondary.withValues(alpha: 0.1)
              : null,
        ),
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16.sp,
                color: isSelected ? AppColors.lightSecondary : Colors.black,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            const Spacer(),
            if (isSelected)
              Icon(
                Remix.check_line,
                color: AppColors.lightSecondary,
                size: 20.sp,
              ),
          ],
        ),
      ),
    );
  }
}

class _BirthdatePickerSheet extends StatefulWidget {
  final DateTime initialDate;
  final Function(DateTime) onDateChanged;

  const _BirthdatePickerSheet({
    required this.initialDate,
    required this.onDateChanged,
  });

  @override
  State<_BirthdatePickerSheet> createState() => _BirthdatePickerSheetState();
}

class _BirthdatePickerSheetState extends State<_BirthdatePickerSheet> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300.h,
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('取消'),
              ),
              Text(
                '选择生日',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
              ),
              TextButton(
                onPressed: () {
                  widget.onDateChanged(_selectedDate);
                  Navigator.pop(context);
                },
                child: const Text('确定'),
              ),
            ],
          ),
          Expanded(
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.date,
              initialDateTime: _selectedDate,
              minimumYear: 1900,
              maximumDate: DateTime.now(),
              onDateTimeChanged: (date) {
                setState(() => _selectedDate = date);
              },
            ),
          ),
        ],
      ),
    );
  }
}
