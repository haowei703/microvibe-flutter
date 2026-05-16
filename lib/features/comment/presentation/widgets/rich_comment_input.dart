import 'dart:io';
import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/utils/responsive_utils.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/search/presentation/widgets/user_mention_bottom_sheet.dart';
import 'package:remixicon/remixicon.dart';

/// 常用表情列表（移除了一些在旧版本系统上无法展示的新表情）
const List<String> kCommonEmojis = [
  '😀',
  '😁',
  '😂',
  '😃',
  '😄',
  '😅',
  '😆',
  '😉',
  '😊',
  '😋',
  '😍',
  '😘',
  '😗',
  '😙',
  '😚',
  '🙂',
  '🤗',
  '🤔',
  '😐',
  '😑',
  '😶',
  '🙄',
  '😏',
  '😣',
  '😥',
  '😮',
  '🤐',
  '😯',
  '😪',
  '😫',
  '😴',
  '😌',
  '😛',
  '😜',
  '😝',
  '🤤',
  '😒',
  '😓',
  '😔',
  '😕',
  '🙃',
  '🤑',
  '😲',
  '☹️',
  '🙁',
  '😖',
  '😞',
  '😟',
  '😤',
  '😢',
  '😭',
  '😦',
  '😧',
  '😨',
  '😩',
  '🤯',
  '😬',
  '😰',
  '😱',
  '🥵',
  '🥶',
  '😳',
  '🤪',
  '😵',
  '😡',
  '😠',
  '🤬',
  '😷',
  '🤒',
  '🤕',
  '🤢',
  '🤮',
  '🤧',
  '😇',
  '🤠',
  '🤡',
  '🥳',
  '🥴',
  '🥺',
  '🤥',
  '🤫',
  '🤭',
  '🧐',
  '🤓',
  '😈',
  '👿',
  '💀',
  '👻',
  '👍',
  '👎',
  '👌',
  '✌️',
  '🤞',
  '🤟',
  '🤘',
  '🤙',
  '👈',
  '👉',
  '👆',
  '👇',
  '✋',
  '🤚',
  '🖐️',
  '🖖',
  '👋',
  '🤝',
  '🙏',
  '👏',
  '💪',
  '❤️',
  '🔥',
  '✨',
  '⭐',
  '🎉',
  '💯',
  '💢',
  '💨',
  '💤',
  '👀',
  '👅',
];

/// 富文本输入框组件，支持表情、@、图片
class RichCommentInput extends StatefulWidget {
  /// 文字输入框控制器
  final TextEditingController controller;

  /// 回复的用户名（显示在 placeholder 内）
  final String? replyToUserName;

  /// 发送回调
  final VoidCallback onSend;

  /// 取消回复
  final VoidCallback? onCancelReply;

  /// 图片选中回调
  final ValueChanged<File>? onImagePicked;

  /// @选人回调（优先级高于 enableMention）
  final VoidCallback? onAtTap;

  /// 是否开启 @ 提及功能，点击 @ 按钮或输入 @ 时弹出选人面板
  final bool enableMention;

  /// 是否暗色模式
  final bool isDark;

  const RichCommentInput({
    super.key,
    required this.controller,
    required this.onSend,
    this.replyToUserName,
    this.onCancelReply,
    this.onImagePicked,
    this.onAtTap,
    this.enableMention = false,
    this.isDark = false,
  });

  @override
  State<RichCommentInput> createState() => _RichCommentInputState();
}

/// @ 提及控制器，将 @[userId:nickname] 显示为红色 @nickname
class CommentMentionController extends TextEditingController {
  CommentMentionController({super.text});

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final regex = RegExp(r'@\[(\d+):([^\]]+)\]');
    final spans = <TextSpan>[];
    int lastIndex = 0;

    for (final match in regex.allMatches(text)) {
      if (match.start > lastIndex) {
        spans.add(
          TextSpan(text: text.substring(lastIndex, match.start), style: style),
        );
      }
      final nickname = match.group(2)!;
      spans.add(
        TextSpan(
          text: '@$nickname',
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
      lastIndex = match.end;
    }

    if (lastIndex < text.length) {
      spans.add(TextSpan(text: text.substring(lastIndex), style: style));
    }

    return TextSpan(children: spans, style: style);
  }
}

class _RichCommentInputState extends State<RichCommentInput> {
  bool _showEmojiPanel = false;
  final FocusNode _focusNode = FocusNode();
  int _mentionCursorPos = 0;
  bool _atTyped = false;
  String _prevText = '';

  @override
  void initState() {
    super.initState();
    if (widget.enableMention) {
      _prevText = widget.controller.text;
      widget.controller.addListener(_onTextChanged);
    }
  }

  @override
  void dispose() {
    if (widget.enableMention) {
      widget.controller.removeListener(_onTextChanged);
    }
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final text = widget.controller.text;
    final selection = widget.controller.selection;
    if (selection.isCollapsed &&
        selection.baseOffset > 0 &&
        text.length > _prevText.length &&
        text[selection.baseOffset - 1] == '@') {
      _mentionCursorPos = selection.baseOffset;
      _atTyped = true;
      _showMentionSheet();
    }
    _prevText = text;
  }

  void _handleAt() {
    if (widget.onAtTap != null) {
      widget.onAtTap!();
      return;
    }
    if (!widget.enableMention) {
      _insertText('@');
      return;
    }
    final text = widget.controller.text;
    final selection = widget.controller.selection;
    _mentionCursorPos = selection.baseOffset >= 0
        ? selection.baseOffset
        : text.length;
    _atTyped = false;
    _showMentionSheet();
  }

  void _showMentionSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => UserMentionBottomSheet(
        onUserSelected: (user) => _insertMention(user),
      ),
    );
  }

  void _insertMention(UserEntity user) {
    final text = widget.controller.text;
    final nickname = user.nickname ?? user.username;
    final pos = _mentionCursorPos;
    final before = _atTyped
        ? text.substring(0, pos - 1)
        : text.substring(0, pos);
    final after = text.substring(pos);
    final mention = '@[${user.id}:$nickname]';
    final newText = '$before$mention $after';

    widget.controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(
        offset: before.length + mention.length + 1,
      ),
    );
    _focusNode.requestFocus();
  }

  void _toggleEmojiPanel() {
    if (_showEmojiPanel) {
      // 关闭表情面板，打开键盘
      setState(() => _showEmojiPanel = false);
      _focusNode.requestFocus();
    } else {
      // 关闭键盘，打开表情面板
      _focusNode.unfocus();
      setState(() => _showEmojiPanel = true);
    }
  }

  void _insertEmoji(String emoji) {
    final text = widget.controller.text;
    final selection = widget.controller.selection;
    final cursorPos = selection.baseOffset >= 0
        ? selection.baseOffset
        : text.length;

    final newText =
        text.substring(0, cursorPos) + emoji + text.substring(cursorPos);
    widget.controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: cursorPos + emoji.length),
    );
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1080,
      imageQuality: 85,
    );
    if (image != null && widget.onImagePicked != null) {
      widget.onImagePicked!(File(image.path));
    }
  }

  void _insertText(String text) {
    final currentText = widget.controller.text;
    final selection = widget.controller.selection;
    final cursorPos = selection.baseOffset >= 0
        ? selection.baseOffset
        : currentText.length;

    final newText =
        currentText.substring(0, cursorPos) +
        text +
        currentText.substring(cursorPos);
    widget.controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: cursorPos + text.length),
    );
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final bgColor = widget.isDark ? AppColors.darkBackground : AppColors.white;
    final borderColor = widget.isDark
        ? const Color(0xFF262626)
        : Colors.grey.withValues(alpha: 0.1);
    final fieldBgColor = widget.isDark
        ? const Color(0xFF1F1F1F)
        : const Color(0xFFF5F5F5);
    final iconColor = widget.isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    final hintColor = widget.isDark
        ? AppColors.darkTextTertiary
        : AppColors.lightTextTertiary;
    final textColor = widget.isDark
        ? AppColors.darkTextPrimary
        : AppColors.black;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 回复提示条
        if (widget.replyToUserName != null)
          _buildReplyBar(iconColor, hintColor),
        // 输入栏
        Container(
          padding: EdgeInsets.fromLTRB(
            12.rW,
            10.rH,
            12.rW,
            10.rH +
                (bottomInset > 0
                    ? bottomInset
                    : (widget.isDark ? 32.rH : 32.rH)),
          ),
          decoration: BoxDecoration(
            color: bgColor,
            border: Border(top: BorderSide(color: borderColor)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.rW),
                  decoration: BoxDecoration(
                    color: fieldBgColor,
                    borderRadius: BorderRadius.circular(24.rR),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: widget.controller,
                          focusNode: _focusNode,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.transparent,
                            hintText: widget.replyToUserName != null
                                ? '回复 @${widget.replyToUserName}...'
                                : '善语结善缘...',
                            hintStyle: AppTextStyles.bodyMedium.copyWith(
                              color: hintColor,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 10.rH,
                            ),
                          ),
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: textColor,
                          ),
                          maxLines: 3,
                          minLines: 1,
                          onTap: () {
                            if (_showEmojiPanel) {
                              setState(() => _showEmojiPanel = false);
                            }
                          },
                          onSubmitted: (_) => widget.onSend(),
                        ),
                      ),
                      // 功能按钮
                      _ActionIcon(
                        icon: Remix.at_line,
                        color: iconColor,
                        onTap: _handleAt,
                      ),
                      _ActionIcon(
                        icon: _showEmojiPanel
                            ? Remix.keyboard_line
                            : Remix.emotion_line,
                        color: _showEmojiPanel
                            ? AppColors.darkSecondary
                            : iconColor,
                        onTap: _toggleEmojiPanel,
                      ),
                      _ActionIcon(
                        icon: Remix.image_line,
                        color: iconColor,
                        onTap: _pickImage,
                      ),
                    ],
                  ),
                ),
              ),
              // 发送按钮
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: widget.controller,
                builder: (context, value, child) {
                  final hasContent = value.text.trim().isNotEmpty;
                  if (!hasContent && widget.replyToUserName == null) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: EdgeInsets.only(left: 10.rW, bottom: 4.rH),
                    child: GestureDetector(
                      onTap: widget.onSend,
                      child: Container(
                        padding: EdgeInsets.all(8.rR),
                        decoration: BoxDecoration(
                          color: AppColors.darkSecondary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Remix.send_plane_2_fill,
                          color: Colors.white,
                          size: 18.rSp,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        // 表情面板
        if (_showEmojiPanel) _buildEmojiPanel(fieldBgColor),
      ],
    );
  }

  Widget _buildReplyBar(Color iconColor, Color hintColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 6.rH),
      color: widget.isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF0F0F0),
      child: Row(
        children: [
          Icon(Remix.reply_line, size: 14.rSp, color: iconColor),
          SizedBox(width: 6.rW),
          Expanded(
            child: Text(
              '回复 @${widget.replyToUserName}',
              style: AppTextStyles.bodySmall.copyWith(
                color: hintColor,
                fontSize: 12.rSp,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          GestureDetector(
            onTap: widget.onCancelReply,
            child: Icon(Remix.close_line, size: 16.rSp, color: iconColor),
          ),
        ],
      ),
    );
  }

  Widget _buildEmojiPanel(Color bgColor) {
    return Container(
      height: 260.rH,
      color: widget.isDark ? AppColors.darkBackground : AppColors.white,
      child: Column(
        children: [
          Divider(
            height: 1,
            color: widget.isDark
                ? const Color(0xFF262626)
                : const Color(0xFFE8E8E8),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(12.rW),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
                mainAxisSpacing: 8.rH,
                crossAxisSpacing: 8.rW,
              ),
              itemCount: kCommonEmojis.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => _insertEmoji(kCommonEmojis[index]),
                  child: Center(
                    child: Text(
                      kCommonEmojis[index],
                      style: TextStyle(fontSize: 24.rSp),
                    ),
                  ),
                );
              },
            ),
          ),
          // 底部操作栏
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 8.rH),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: widget.isDark
                      ? const Color(0xFF262626)
                      : const Color(0xFFE8E8E8),
                ),
              ),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    // 使用 characters 处理，避免拆分 emoji 的 surrogate pairs 导致 crash
                    final text = widget.controller.text;
                    if (text.isNotEmpty) {
                      final newText = text.characters.skipLast(1).toString();
                      widget.controller.value = TextEditingValue(
                        text: newText,
                        selection: TextSelection.collapsed(
                          offset: newText.length,
                        ),
                      );
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.rW,
                      vertical: 6.rH,
                    ),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(16.rR),
                    ),
                    child: Icon(
                      Remix.delete_back_2_line,
                      size: 20.rSp,
                      color: widget.isDark
                          ? AppColors.darkTextPrimary
                          : AppColors.lightTextPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 功能图标按钮
class _ActionIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionIcon({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(left: 10.rW),
        child: Icon(icon, color: color, size: 20.rSp),
      ),
    );
  }
}
