import 'dart:io' show File;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:remixicon/remixicon.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:textfield_tags/textfield_tags.dart';
import 'package:microvibe/features/video/domain/entities/video_upload_draft_entity.dart';
import 'package:microvibe/features/video/domain/entities/category_entity.dart';
import 'package:microvibe/features/video/presentation/bloc/upload_video_bloc.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/utils/toast_utils.dart';

class VideoUploadPage extends StatefulWidget {
  const VideoUploadPage({super.key});

  @override
  State<VideoUploadPage> createState() => _VideoUploadPageState();
}

class _VideoUploadPageState extends State<VideoUploadPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  late TextfieldTagsController<String> _stringTagController;
  final List<String> _tags = [];
  CategoryEntity? _selectedCategory;

  bool _isPublic = true;
  bool _allowComment = true;

  final ImagePicker _picker = ImagePicker();
  XFile? _selectedVideo;
  XFile? _selectedCover;

  late final Player _player = Player();
  late final VideoController _controller = VideoController(_player);

  @override
  void initState() {
    super.initState();
    _stringTagController = TextfieldTagsController<String>();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<UploadVideoBloc>(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: AppColors.darkBackground,
            appBar: AppBar(
              title: Text(
                '发布',
                style: AppTextStyles.titleLarge.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
              centerTitle: true,
              backgroundColor: AppColors.darkBackground,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Remix.close_line, color: AppColors.white),
                onPressed: () => _handleBack(context),
              ),
              actions: [
                TextButton(
                  onPressed: () => _submitUpload(context),
                  child: Text(
                    '发布',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: const Color(0xFFFF0050),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
              ],
            ),
            body: BlocConsumer<UploadVideoBloc, UploadVideoState>(
              listener: (context, state) {
                state.maybeWhen(
                  initial: (categories, isCategoriesLoading, draft) {
                    if (draft != null &&
                        _selectedVideo == null &&
                        _titleController.text.isEmpty) {
                      _showRestoreDraftDialog(context, draft);
                    }
                  },
                  success: (video, _, _) {
                    ToastUtils.success('视频上传成功，正在后台审核制码流！');
                    context.pop();
                  },
                  failure: (msg, _, _) {
                    ToastUtils.error('上传失败: $msg');
                  },
                  orElse: () {},
                );
              },
              builder: (context, state) {
                final isUploading = state.maybeWhen(
                  uploading: (_, _) => true,
                  orElse: () => false,
                );

                return Stack(
                  children: [
                    SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 12.h),
                          _buildTopSection(isUploading),
                          SizedBox(height: 16.h),
                          _buildQuickTagsSection(),
                          SizedBox(height: 24.h),
                          _buildDivider(),
                          _buildOptionsSection(state),
                          SizedBox(height: 40.h),
                        ],
                      ),
                    ),
                    if (isUploading)
                      Container(
                        color: Colors.black54,
                        child: const Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0xFFFF0050),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }

  void _submitUpload(BuildContext context) {
    if (_selectedVideo == null) {
      ToastUtils.warning('请选择视频');
      return;
    }

    final title = _titleController.text.trim();
    if (title.isEmpty) {
      ToastUtils.warning('请输入标题');
      return;
    }

    context.read<UploadVideoBloc>().add(
      UploadVideoEvent.uploadRequested(
        filePath: _selectedVideo!.path,
        fileName: _selectedVideo!.name,
        coverPath: _selectedCover?.path,
        coverName: _selectedCover?.name,
        title: title,
        description: _descController.text.trim(),
        categoryId: _selectedCategory?.id,
        tags: _stringTagController.getTags?.join(','),
        isPublic: _isPublic,
        allowComment: _allowComment,
      ),
    );
  }

  Widget _buildTopSection(bool isUploading) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column: Title and Description
        Expanded(
          child: Column(
            children: [
              Container(
                height: 60.h,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: TextField(
                  controller: _titleController,
                  enabled: !isUploading,
                  style: AppTextStyles.bodyLarge.copyWith(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: '写个标题吧...',
                    hintStyle: TextStyle(
                      color: Colors.white38,
                      fontSize: 16.sp,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                height: 100.h,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: TextField(
                  controller: _descController,
                  enabled: !isUploading,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: Colors.white70,
                  ),
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: '添加描述...',
                    hintStyle: TextStyle(
                      color: Colors.white38,
                      fontSize: 14.sp,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        // Right Column: Video Preview
        _buildVideoPreviewBox(),
      ],
    );
  }

  Widget _buildVideoPreviewBox() {
    return GestureDetector(
      onTap: _pickVideo,
      child: Container(
        width: 110.w,
        height: 168.h, // matches the combined height of textfields approx
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: Colors.white.withValues(alpha: 0.02)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: _selectedVideo == null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Remix.video_add_line,
                      color: Colors.white38,
                      size: 36.sp,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      '选择视频',
                      style: TextStyle(color: Colors.white38, fontSize: 12.sp),
                    ),
                  ],
                )
              : Stack(
                  fit: StackFit.expand,
                  children: [
                    Video(
                      controller: _controller,
                      fit: BoxFit.cover,
                      fill: Colors.black, // fix black screen issues possibly
                    ),
                    Positioned(
                      top: 4.h,
                      right: 4.w,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedVideo = null;
                            _player.pause();
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.all(4.w),
                          decoration: const BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Remix.close_line,
                            color: Colors.white,
                            size: 16.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Future<void> _pickVideo() async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);
    if (video != null) {
      setState(() {
        _selectedVideo = video;
        _player.open(Media(video.path));
      });
    }
  }

  Widget _buildQuickTagsSection() {
    return Row(
      children: [
        _buildActionChip(
          icon: Remix.hashtag,
          label: '话题',
          onTap: () {
            // Can open a modal or focus the tag input below
            ToastUtils.info('将在底部标签栏输入');
          },
        ),
        SizedBox(width: 12.w),
        _buildActionChip(
          icon: Remix.at_line,
          label: '好友',
          onTap: () {
            ToastUtils.info('支持@好友功能即将上线');
          },
        ),
      ],
    );
  }

  Widget _buildActionChip({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white70, size: 16.sp),
            SizedBox(width: 4.w),
            Text(
              label,
              style: TextStyle(color: Colors.white70, fontSize: 13.sp),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionsSection(UploadVideoState state) {
    final isUploading = state.maybeWhen(
      uploading: (_, _) => true,
      orElse: () => false,
    );
    final categories = state.categories;

    // Handle restored category from draft
    if (_restoredCategoryId != null &&
        categories.isNotEmpty &&
        _selectedCategory == null) {
      try {
        _selectedCategory = categories.firstWhere(
          (c) => c.id == _restoredCategoryId,
        );
        _restoredCategoryId = null; // Clear after restoration
      } catch (_) {}
    }

    return Column(
      children: [
        _buildCoverRow(),
        _buildCategoryRow(categories, isUploading),
        _buildTagInputRow(isUploading),
        SizedBox(height: 16.h),
        _buildSwitchRow(
          icon: Remix.global_line,
          label: '公开此视频',
          value: _isPublic,
          onChanged: (val) => setState(() => _isPublic = val),
        ),
        _buildSwitchRow(
          icon: Remix.chat_3_line,
          label: '允许评论',
          value: _allowComment,
          onChanged: (val) => setState(() => _allowComment = val),
        ),
      ],
    );
  }

  Widget _buildCoverRow() {
    return InkWell(
      onTap: _pickCover,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: Row(
          children: [
            Icon(Remix.image_line, color: Colors.white70, size: 22.sp),
            SizedBox(width: 16.w),
            Text(
              '设置封面',
              style: AppTextStyles.bodyLarge.copyWith(color: Colors.white),
            ),
            const Spacer(),
            if (_selectedCover != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: Image.file(
                  File(_selectedCover!.path),
                  width: 36.w,
                  height: 36.w,
                  fit: BoxFit.cover,
                ),
              )
            else
              Text(
                '选择预览图',
                style: TextStyle(color: Colors.white38, fontSize: 14.sp),
              ),
            SizedBox(width: 8.w),
            Icon(Remix.arrow_right_s_line, color: Colors.white24, size: 20.sp),
          ],
        ),
      ),
    );
  }

  Future<void> _pickCover() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedCover = image;
      });
    }
  }

  Widget _buildCategoryRow(List<CategoryEntity> categories, bool isUploading) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Row(
        children: [
          Icon(Remix.grid_line, color: Colors.white70, size: 22.sp),
          SizedBox(width: 16.w),
          Text(
            '分类',
            style: AppTextStyles.bodyLarge.copyWith(color: Colors.white),
          ),
          const Spacer(),
          DropdownButtonHideUnderline(
            child: DropdownButton2<CategoryEntity>(
              isExpanded: true,
              hint: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '选择',
                    style: TextStyle(fontSize: 14.sp, color: Colors.white38),
                  ),
                ],
              ),
              iconStyleData: IconStyleData(
                icon: Icon(
                  Remix.arrow_right_s_line,
                  color: Colors.white24,
                  size: 20.sp,
                ),
              ),
              items: categories
                  .map(
                    (item) => DropdownMenuItem<CategoryEntity>(
                      value: item,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          item.name,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
              value: _selectedCategory,
              onChanged: isUploading
                  ? null
                  : (value) {
                      setState(() {
                        _selectedCategory = value;
                      });
                    },
              buttonStyleData: ButtonStyleData(height: 30.h, width: 120.w),
              menuItemStyleData: const MenuItemStyleData(height: 40),
              dropdownStyleData: DropdownStyleData(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: const Color(0xFF2A2A2A),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagInputRow(bool isUploading) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Remix.hashtag, color: Colors.white70, size: 22.sp),
          SizedBox(width: 16.w),
          Text(
            '标签',
            style: AppTextStyles.bodyLarge.copyWith(color: Colors.white),
          ),
          const Spacer(),
          Container(
            width: 160.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: TextFieldTags<String>(
              textfieldTagsController: _stringTagController,
              initialTags: _tags,
              textSeparators: const [' ', ','],
              letterCase: LetterCase.normal,
              validator: (String tag) {
                if (tag.isEmpty) {
                  return '不能为空';
                }
                if (_stringTagController.getTags!.contains(tag)) {
                  return '已存在';
                }
                return null;
              },
              inputFieldBuilder: (context, values) {
                return TextField(
                  controller: values.textEditingController,
                  focusNode: values.focusNode,
                  enabled: !isUploading,
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 13.sp,
                  ), // Red text for input
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 10.h,
                    ),
                    border: InputBorder.none,
                    hintText: values.tags.isEmpty ? '用逗号分隔' : '',
                    hintStyle: TextStyle(
                      color: Colors.white24,
                      fontSize: 13.sp,
                    ),
                    prefixIconConstraints: BoxConstraints(maxWidth: 100.w),
                    prefixIcon: values.tags.isNotEmpty
                        ? SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: values.tags.map((String tag) {
                                return Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(4.r),
                                    ),
                                    color: Colors.white.withValues(alpha: 0.1),
                                  ),
                                  margin: EdgeInsets.only(left: 6.w),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 6.w,
                                    vertical: 4.h,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '#$tag',
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 12.sp,
                                        ), // Red label text here
                                      ),
                                      SizedBox(width: 2.w),
                                      InkWell(
                                        child: Icon(
                                          Remix.close_line,
                                          size: 14.sp,
                                          color: Colors.white54,
                                        ),
                                        onTap: () => values.onTagRemoved(tag),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          )
                        : null,
                  ),
                  onChanged: values.onTagChanged,
                  onSubmitted: values.onTagSubmitted,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchRow({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 22.sp),
          SizedBox(width: 16.w),
          Text(
            label,
            style: AppTextStyles.bodyLarge.copyWith(color: Colors.white),
          ),
          const Spacer(),
          Switch(
            value: value,
            onChanged: onChanged,
            thumbColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return const Color(0xFFFF0050);
              }
              return Colors.white70;
            }),
            trackColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return const Color(0xFFFF0050).withValues(alpha: 0.5);
              }
              return Colors.white24;
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, color: Colors.white.withValues(alpha: 0.05));
  }

  void _handleBack(BuildContext context) {
    if (_selectedVideo != null ||
        _titleController.text.isNotEmpty ||
        _descController.text.isNotEmpty) {
      _showSaveDraftDialog(context);
    } else {
      context.pop();
    }
  }

  void _showSaveDraftDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A2A),
        title: const Text('保存草稿', style: TextStyle(color: Colors.white)),
        content: const Text(
          '退出前是否将当前内容保存为草稿？',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext); // Close dialog
              context.pop(); // Exit page
            },
            child: const Text('不保存', style: TextStyle(color: Colors.white38)),
          ),
          TextButton(
            onPressed: () {
              final draft = VideoUploadDraftEntity(
                videoPath: _selectedVideo?.path,
                title: _titleController.text.trim(),
                description: _descController.text.trim(),
                categoryId: _selectedCategory?.id,
                tags: _stringTagController.getTags?.join(','),
                isPublic: _isPublic,
                allowComment: _allowComment,
                savedAt: DateTime.now(),
              );
              context.read<UploadVideoBloc>().add(
                UploadVideoEvent.draftSaved(draft),
              );
              Navigator.pop(dialogContext);
              context.pop();
            },
            child: const Text('保存', style: TextStyle(color: Color(0xFFFF0050))),
          ),
        ],
      ),
    );
  }

  void _showRestoreDraftDialog(
    BuildContext context,
    VideoUploadDraftEntity draft,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A2A),
        title: const Text('恢复上次内容', style: TextStyle(color: Colors.white)),
        content: Text(
          '发现您有上次保存的草稿（${draft.savedAt?.toLocal().toString().split('.')[0] ?? ''}），是否恢复？',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.read<UploadVideoBloc>().add(
                const UploadVideoEvent.draftCleared(),
              );
              Navigator.pop(dialogContext);
            },
            child: const Text('忽略', style: TextStyle(color: Colors.white38)),
          ),
          TextButton(
            onPressed: () {
              _onRestoreDraft(draft);
              Navigator.pop(dialogContext);
            },
            child: const Text('还原', style: TextStyle(color: Color(0xFFFF0050))),
          ),
        ],
      ),
    );
  }

  void _onRestoreDraft(VideoUploadDraftEntity draft) {
    setState(() {
      _titleController.text = draft.title ?? '';
      _descController.text = draft.description ?? '';
      _isPublic = draft.isPublic ?? true;
      _allowComment = draft.allowComment ?? true;

      if (draft.videoPath != null) {
        _selectedVideo = XFile(draft.videoPath!);
        _player.open(Media(_selectedVideo!.path));
      }

      if (draft.tags != null && draft.tags!.isNotEmpty) {
        final tagList = draft.tags!.split(',');
        for (final tag in tagList) {
          if (tag.trim().isNotEmpty) {
            _stringTagController.onTagSubmitted(tag.trim());
          }
        }
      }
    });

    if (draft.categoryId != null) {
      _restoredCategoryId = draft.categoryId;
    }
  }

  int? _restoredCategoryId;

  @override
  void dispose() {
    _player.dispose();
    _titleController.dispose();
    _descController.dispose();
    _stringTagController.dispose();
    super.dispose();
  }
}
