import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';

/// 解析并显示带 @ 提及的文本（用于简介）
///
/// 存储格式：@[userId] （前端保存时）
/// 后端返回格式：@[userId:nickname] （后端查询时实时解析最新昵称）
/// 显示格式：@nickname （前端显示，红色+可点击）
class MentionText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow? overflow;

  const MentionText({
    super.key,
    required this.text,
    this.style,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final spans = _parseText(text, context);
    return RichText(
      text: TextSpan(
        style: style ?? DefaultTextStyle.of(context).style,
        children: spans,
      ),
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.clip,
    );
  }

  List<TextSpan> _parseText(String text, BuildContext context) {
    final spans = <TextSpan>[];
    // 匹配后端返回的 @[userId:nickname] 格式
    final regex = RegExp(r'@\[(\d+):([^\]]+)\]');
    int lastIndex = 0;

    for (final match in regex.allMatches(text)) {
      // 添加 @ 之前的普通文本
      if (match.start > lastIndex) {
        spans.add(TextSpan(text: text.substring(lastIndex, match.start)));
      }

      // 提取 userId 和 nickname
      final userIdStr = match.group(1)!;
      final userId = int.parse(userIdStr);
      final nickname = match.group(2)!;

      // 添加 @ 提及（红色+可点击）
      spans.add(
        TextSpan(
          text: '@$nickname',
          style: (style ?? const TextStyle()).copyWith(
            color: AppColors.secondary,
            fontWeight: FontWeight.w500,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              // 跳转到用户主页
              context.pushNamed(
                RoutePaths.userProfile.name,
                pathParameters: {'userId': userId.toString()},
              );
            },
        ),
      );

      lastIndex = match.end;
    }

    // 添加剩余的普通文本
    if (lastIndex < text.length) {
      spans.add(TextSpan(text: text.substring(lastIndex)));
    }

    return spans;
  }

  /// 从文本中提取所有被 @ 的用户ID（用于前端保存时）
  static List<int> extractMentionedUserIds(String text) {
    // 匹配 @[userId] 或 @[userId:nickname] 格式
    final regex = RegExp(r'@\[(\d+)(?::[^\]]+)?\]');
    final userIds = <int>[];

    for (final match in regex.allMatches(text)) {
      final userIdStr = match.group(1)!;
      userIds.add(int.parse(userIdStr));
    }

    return userIds;
  }
}
