import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/features/creator/presentation/bloc/creator_cubit.dart';
import 'package:remixicon/remixicon.dart';
import 'package:microvibe/features/video/data/models/category_model.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:image_picker/image_picker.dart';

class CreatorToolsSection extends StatefulWidget {
  const CreatorToolsSection({super.key});

  @override
  State<CreatorToolsSection> createState() => _CreatorToolsSectionState();
}

class _CreatorToolsSectionState extends State<CreatorToolsSection> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  CategoryModel? _selectedCategory;
  bool _isPublic = true;
  bool _allowComment = true;
  XFile? _selectedFile;
  bool _isDragging = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickVideo() async {
    final picker = ImagePicker();
    final video = await picker.pickVideo(source: ImageSource.gallery);
    if (video != null) {
      setState(() => _selectedFile = video);
    }
  }

  Future<void> _handleUpload(BuildContext context) async {
    if (_selectedFile == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('请先选择或拖拽视频文件')));
      return;
    }

    if (_formKey.currentState!.validate() && _selectedCategory != null) {
      final bytes = await _selectedFile!.readAsBytes();

      if (context.mounted) {
        context.read<CreatorCubit>().publishVideo(
          filePath: _selectedFile!.path,
          fileName: _selectedFile!.name,
          bytes: bytes,
          title: _titleController.text,
          description: _descriptionController.text,
          categoryId: _selectedCategory!.id,
          isPublic: _isPublic,
          allowComment: _allowComment,
        );
      }
    } else if (_selectedCategory == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('请选择视频分类')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CreatorCubit, CreatorState>(
      listener: (context, state) {
        if (state.uploadSuccess == true) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('视频发布成功！')));
          setState(() {
            _selectedFile = null;
            _titleController.clear();
            _descriptionController.clear();
            _selectedCategory = null;
          });
          context.read<CreatorCubit>().resetUploadStatus();
        } else if (state.uploadError != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('发布失败: ${state.uploadError}')));
        }
      },
      builder: (context, state) {
        return SingleChildScrollView(
          padding: EdgeInsets.all(40.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Remix.send_plane_2_fill, color: Colors.red, size: 28.w),
                  SizedBox(width: 12.w),
                  Text(
                    '发布作品',
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 2, child: _buildUploadZone(state)),
                  SizedBox(width: 48.w),
                  Expanded(flex: 3, child: _buildUploadForm(state)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildUploadZone(CreatorState state) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DropTarget(
      onDragDone: (detail) {
        if (detail.files.isNotEmpty) {
          final file = detail.files.first;
          if (file.name.toLowerCase().endsWith('.mp4') ||
              file.name.toLowerCase().endsWith('.mov') ||
              file.name.toLowerCase().endsWith('.m4v')) {
            setState(() => _selectedFile = file);
          } else {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('目前仅支持 mp4, mov 格式')));
          }
        }
      },
      onDragEntered: (detail) => setState(() => _isDragging = true),
      onDragExited: (detail) => setState(() => _isDragging = false),
      child: InkWell(
        onTap: state.isUploading ? null : _pickVideo,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          height: 500.h,
          decoration: BoxDecoration(
            color: _isDragging
                ? Colors.red.withValues(alpha: 0.05)
                : (isDark
                      ? Colors.white.withValues(alpha: 0.02)
                      : Colors.black.withValues(alpha: 0.02)),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: _isDragging
                  ? Colors.red
                  : (isDark ? Colors.white10 : Colors.black12),
              width: 2,
              style: _selectedFile == null
                  ? BorderStyle.solid
                  : BorderStyle.none,
            ),
          ),
          child: Stack(
            children: [
              Center(
                child: _selectedFile == null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.all(24.w),
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Remix.upload_cloud_2_line,
                              size: 48.w,
                              color: Colors.red,
                            ),
                          ),
                          SizedBox(height: 24.h),
                          Text(
                            '点击或拖拽视频到此处上传',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white70 : Colors.black87,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            '建议上传 720P 以上视频，大小不超过 500MB',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: isDark ? Colors.white30 : Colors.black38,
                            ),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Remix.video_fill, size: 80.w, color: Colors.red),
                          SizedBox(height: 16.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Text(
                              _selectedFile!.name,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: isDark ? Colors.white70 : Colors.black87,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          TextButton(
                            onPressed: state.isUploading
                                ? null
                                : () => setState(() => _selectedFile = null),
                            child: const Text(
                              '更换视频',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
              ),
              if (state.isUploading)
                Container(
                  decoration: BoxDecoration(
                    color: (isDark ? Colors.black : Colors.white).withValues(
                      alpha: 0.8,
                    ),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            value: state.uploadProgress,
                            color: Colors.red,
                            strokeWidth: 6,
                          ),
                          SizedBox(height: 24.h),
                          Text(
                            '正在上传 ${(state.uploadProgress * 100).toInt()}%',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          const Text(
                            '请勿关闭页面，耐心等待...',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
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

  Widget _buildUploadForm(CreatorState state) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(32.w),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.02)
            : Colors.black.withValues(alpha: 0.01),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel('标题'),
            TextFormField(
              controller: _titleController,
              validator: (v) => v?.isEmpty == true ? '请输入标题' : null,
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              decoration: _buildInputDecoration('好的标题能获得更多推荐', isDark),
            ),
            SizedBox(height: 24.h),
            _buildLabel('简介'),
            TextFormField(
              controller: _descriptionController,
              maxLines: 4,
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              decoration: _buildInputDecoration('添加视频描述，让观众更了解你的作品', isDark),
            ),
            SizedBox(height: 24.h),
            _buildLabel('分类'),
            _buildCategoryDropdown(state.categories, isDark),
            SizedBox(height: 32.h),
            Divider(color: isDark ? Colors.white10 : Colors.black12),
            SizedBox(height: 16.h),
            _buildSwitch(
              '公开作品',
              '开启后所有人可见',
              _isPublic,
              (v) => setState(() => _isPublic = v),
            ),
            SizedBox(height: 16.h),
            _buildSwitch(
              '允许评论',
              '开启后观众可以发表评论',
              _allowComment,
              (v) => setState(() => _allowComment = v),
            ),
            SizedBox(height: 48.h),
            SizedBox(
              width: double.infinity,
              height: 54.h,
              child: ElevatedButton(
                onPressed: state.isUploading
                    ? null
                    : () => _handleUpload(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.withValues(alpha: 0.3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  state.isUploading ? '正在上传...' : '立即发布',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white70 : Colors.black54,
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hint, bool isDark) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: isDark ? Colors.white24 : Colors.black26,
        fontSize: 14.sp,
      ),
      fillColor: isDark
          ? Colors.white.withValues(alpha: 0.05)
          : Colors.black.withValues(alpha: 0.03),
      filled: true,
      contentPadding: EdgeInsets.all(16.w),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
    );
  }

  Widget _buildCategoryDropdown(List<CategoryModel> categories, bool isDark) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<CategoryModel>(
          value: _selectedCategory,
          hint: Text(
            '选择分类',
            style: TextStyle(
              color: isDark ? Colors.white24 : Colors.black26,
              fontSize: 14.sp,
            ),
          ),
          isExpanded: true,
          dropdownColor: isDark ? const Color(0xFF1F2937) : Colors.white,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 14.sp,
          ),
          items: categories
              .map((c) => DropdownMenuItem(value: c, child: Text(c.name)))
              .toList(),
          onChanged: (val) => setState(() => _selectedCategory = val),
        ),
      ),
    );
  }

  Widget _buildSwitch(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: isDark ? Colors.white30 : Colors.black38,
                ),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: Colors.red,
          activeTrackColor: Colors.red.withValues(alpha: 0.2),
        ),
      ],
    );
  }
}
