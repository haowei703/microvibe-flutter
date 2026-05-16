import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:microvibe/features/search/presentation/widgets/user_mention_bottom_sheet.dart';
import 'package:microvibe/shared/widgets/loaders/loading_overlay.dart';

/// 一条 @ 提及记录，记录在显示文本中的位置
class _MentionSpan {
  final int userId;
  final String nickname;
  int start; // 在显示文本中的起始位置（含 @）
  int get end => start + displayText.length;
  String get displayText => '@$nickname';
  String get storageText => '@[$userId]';

  _MentionSpan({
    required this.userId,
    required this.nickname,
    required this.start,
  });
}

/// 支持 @ 提及高亮的 TextEditingController
class _MentionTextEditingController extends TextEditingController {
  final List<_MentionSpan> mentions;

  _MentionTextEditingController({super.text, required this.mentions});

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    if (mentions.isEmpty) {
      return TextSpan(text: text, style: style);
    }

    final spans = <TextSpan>[];
    int lastIndex = 0;

    // 按 start 排序
    final sorted = List<_MentionSpan>.from(mentions)
      ..sort((a, b) => a.start.compareTo(b.start));

    for (final mention in sorted) {
      if (mention.start < lastIndex || mention.end > text.length) continue;

      // 普通文本
      if (mention.start > lastIndex) {
        spans.add(
          TextSpan(
            text: text.substring(lastIndex, mention.start),
            style: style,
          ),
        );
      }

      // @ 提及文本（红色）
      spans.add(
        TextSpan(
          text: text.substring(mention.start, mention.end),
          style:
              style?.copyWith(
                color: AppColors.secondary,
                fontWeight: FontWeight.w500,
              ) ??
              const TextStyle(
                color: AppColors.secondary,
                fontWeight: FontWeight.w500,
              ),
        ),
      );

      lastIndex = mention.end;
    }

    // 剩余普通文本
    if (lastIndex < text.length) {
      spans.add(TextSpan(text: text.substring(lastIndex), style: style));
    }

    return TextSpan(children: spans, style: style);
  }
}

class EditBioPage extends StatefulWidget {
  final String? initialBio;

  const EditBioPage({super.key, this.initialBio});

  @override
  State<EditBioPage> createState() => _EditBioPageState();
}

class _EditBioPageState extends State<EditBioPage> {
  late _MentionTextEditingController _controller;
  late FocusNode _focusNode;
  late String _initialStorageText;
  bool _hasChanges = false;
  bool _isSaving = false;
  int _cursorPosition = 0;

  @override
  void initState() {
    super.initState();
    final mentions = <_MentionSpan>[];
    // 将后端返回的 @[userId:nickname] 格式解析为显示文本和 mention 映射
    final displayText = _parseInitialBio(widget.initialBio ?? '', mentions);
    _controller = _MentionTextEditingController(
      text: displayText,
      mentions: mentions,
    );
    // 将初始 bio 转为存储格式，用于后续比较是否有修改
    _initialStorageText = _buildStorageText();
    _focusNode = FocusNode();
    _controller.addListener(_onTextChanged);
  }

  /// 将 @[userId:nickname] 格式解析为显示用的 @nickname，并记录 mention 映射
  String _parseInitialBio(String bio, List<_MentionSpan> mentions) {
    final regex = RegExp(r'@\[(\d+):([^\]]+)\]');
    final buffer = StringBuffer();
    int lastIndex = 0;

    for (final match in regex.allMatches(bio)) {
      buffer.write(bio.substring(lastIndex, match.start));

      final userId = int.parse(match.group(1)!);
      final nickname = match.group(2)!;
      final start = buffer.length;

      mentions.add(
        _MentionSpan(userId: userId, nickname: nickname, start: start),
      );

      buffer.write('@$nickname');
      lastIndex = match.end;
    }

    buffer.write(bio.substring(lastIndex));
    return buffer.toString();
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final storageText = _buildStorageText();
    setState(() {
      _hasChanges = storageText != _initialStorageText;
    });

    // 检测 @ 符号
    final text = _controller.text;
    final selection = _controller.selection;
    if (selection.baseOffset > 0 && selection.isCollapsed) {
      final lastChar = text.substring(
        selection.baseOffset - 1,
        selection.baseOffset,
      );
      if (lastChar == '@') {
        // 确保不是在某个 mention 中间
        final inMention = _controller.mentions.any(
          (m) =>
              selection.baseOffset > m.start && selection.baseOffset <= m.end,
        );
        if (!inMention) {
          _cursorPosition = selection.baseOffset;
          _showMentionBottomSheet();
        }
      }
    }

    // 检查是否有 mention 被破坏（用户在 mention 中间编辑了文本）
    _cleanupBrokenMentions();
  }

  /// 检查并清理被破坏的 mention
  void _cleanupBrokenMentions() {
    _controller.mentions.removeWhere((mention) {
      if (mention.start >= _controller.text.length) return true;
      if (mention.end > _controller.text.length) return true;
      final actual = _controller.text.substring(mention.start, mention.end);
      return actual != mention.displayText;
    });
  }

  void _showMentionBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => UserMentionBottomSheet(
        onUserSelected: (user) {
          _insertMention(user);
        },
      ),
    );
  }

  void _insertMention(UserEntity user) {
    final text = _controller.text;
    final nickname = user.nickname ?? user.username;
    final beforeAt = text.substring(0, _cursorPosition - 1); // 去掉已输入的 @
    final afterAt = text.substring(_cursorPosition);
    final displayMention = '@$nickname';
    final newText = '$beforeAt$displayMention $afterAt';

    // 计算新 mention 插入后，已有 mention 的偏移量变化
    final insertStart = beforeAt.length;
    final insertLength = displayMention.length + 1; // +1 for trailing space
    final removedLength = 1; // 去掉的 @ 字符
    final delta = insertLength - removedLength;

    // 更新已有 mention 的位置
    for (final m in _controller.mentions) {
      if (m.start >= _cursorPosition - 1) {
        m.start += delta;
      }
    }

    // 添加新 mention
    _controller.mentions.add(
      _MentionSpan(userId: user.id, nickname: nickname, start: insertStart),
    );

    _controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(
        offset: insertStart + displayMention.length + 1,
      ),
    );

    _focusNode.requestFocus();
  }

  /// 将显示文本转换为存储文本（@nickname -> @[userId]）
  String _buildStorageText() {
    final text = _controller.text;
    if (_controller.mentions.isEmpty) return text;

    final sorted = List<_MentionSpan>.from(_controller.mentions)
      ..sort((a, b) => a.start.compareTo(b.start));

    final buffer = StringBuffer();
    int lastIndex = 0;

    for (final mention in sorted) {
      if (mention.start < lastIndex || mention.end > text.length) continue;
      buffer.write(text.substring(lastIndex, mention.start));
      buffer.write(mention.storageText);
      lastIndex = mention.end;
    }

    buffer.write(text.substring(lastIndex));
    return buffer.toString();
  }

  void _save() {
    if (!_hasChanges) return;
    _isSaving = true;
    final storageText = _buildStorageText();
    LoadingOverlay.show(context);
    context.read<ProfileBloc>().add(
      ProfileEvent.updateProfile(bio: storageText),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocListener<ProfileBloc, ProfileState>(
      listenWhen: (_, _) => _isSaving,
      listener: (context, state) {
        if (state.status == ProfileStatus.success) {
          LoadingOverlay.dismiss();
          context.pop();
        } else if (state.status == ProfileStatus.failure) {
          _isSaving = false;
          LoadingOverlay.dismiss();
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage ?? '保存失败')));
        }
      },
      child: Scaffold(
        backgroundColor: isDark
            ? AppColors.darkBackground
            : AppColors.lightBackground,
        appBar: AppBar(
          backgroundColor: isDark
              ? AppColors.darkSurface
              : AppColors.lightSurface,
          elevation: 0,
          automaticallyImplyLeading: false,
          leadingWidth: 72.w,
          leading: TextButton(
            onPressed: () => context.pop(),
            child: Text(
              '取消',
              maxLines: 1,
              style: TextStyle(
                fontSize: 16.sp,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
          ),
          title: Text(
            '修改简介',
            style: TextStyle(
              fontSize: 17.sp,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
            ),
          ),
          centerTitle: true,
          actions: [
            Opacity(
              opacity: _hasChanges ? 1.0 : 0.4,
              child: TextButton(
                onPressed: _hasChanges ? _save : null,
                child: Text(
                  '保存',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.lightSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.all(16.w),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            autofocus: true,
            maxLength: 80,
            maxLines: null,
            style: TextStyle(
              fontSize: 16.sp,
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
            ),
            decoration: InputDecoration(
              hintText: '介绍一下自己吧',
              hintStyle: TextStyle(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
              border: InputBorder.none,
              counterStyle: TextStyle(
                fontSize: 12.sp,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
