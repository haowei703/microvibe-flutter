import 'package:flutter/material.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/utils/responsive_utils.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:remixicon/remixicon.dart';

class VideoActionSidebar extends StatelessWidget {
  final String userAvatar;
  final bool isFollowed;
  final int likeCount;
  final int commentCount;
  final int favoriteCount;
  final int shareCount;
  final bool isFavorited;
  final bool isLiked;
  final VoidCallback onLikeTap;
  final VoidCallback onCommentTap;
  final VoidCallback onFavoriteTap;
  final VoidCallback onShareTap;
  final VoidCallback onFollowTap;
  final VoidCallback? onAvatarTap;

  const VideoActionSidebar({
    super.key,
    required this.userAvatar,
    required this.isFollowed,
    required this.likeCount,
    required this.commentCount,
    required this.favoriteCount,
    required this.shareCount,
    required this.isFavorited,
    required this.isLiked,
    required this.onLikeTap,
    required this.onCommentTap,
    required this.onFavoriteTap,
    required this.onShareTap,
    required this.onFollowTap,
    this.onAvatarTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 用户头像 + 关注按钮
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            UserAvatar(
              avatarUrl: userAvatar,
              size: 48.rW,
              borderColor: AppColors.white,
              borderWidth: 1.5,
              onTap: onAvatarTap,
            ),
            if (!isFollowed)
              Positioned(
                bottom: -8.rH,
                child: GestureDetector(
                  onTap: onFollowTap,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFE2C55), // 抖音红
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.add,
                      size: 16.rSp,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),

        SizedBox(height: 24.rH),

        // 点赞
        _ActionButton(
          icon: Remix.heart_3_fill,
          iconColor: isLiked ? const Color(0xFFFE2C55) : AppColors.white,
          count: likeCount,
          onTap: onLikeTap,
        ),

        SizedBox(height: 22.rH),

        // 评论
        _ActionButton(
          icon: Remix.chat_3_fill,
          iconColor: AppColors.white,
          count: commentCount,
          onTap: onCommentTap,
        ),

        SizedBox(height: 24.rH),

        // 收藏
        _ActionButton(
          icon: Remix.star_fill,
          iconColor: isFavorited ? const Color(0xFFFFD700) : AppColors.white,
          count: favoriteCount,
          onTap: onFavoriteTap,
        ),

        SizedBox(height: 24.rH),

        // 分享
        _ActionButton(
          icon: Remix.share_forward_fill,
          iconColor: AppColors.white,
          count: shareCount,
          onTap: onShareTap,
        ),

        SizedBox(height: 32.rH),

        // 旋转音乐唱片
        const _MusicDisk(),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final int count;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.iconColor,
    required this.count,
    required this.onTap,
  });

  String _formatCount(int count) {
    if (count >= 10000) {
      return '${(count / 10000).toStringAsFixed(1)}w';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            icon,
            size: 30.rSp,
            color: iconColor,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.3),
                offset: const Offset(0, 1),
                blurRadius: 4,
              ),
            ],
          ),
          SizedBox(height: 4.rH),
          Text(
            _formatCount(count),
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 13.rSp,
              color: AppColors.white,
              fontWeight: FontWeight.w500,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  offset: const Offset(0, 1),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MusicDisk extends StatefulWidget {
  const _MusicDisk();

  @override
  State<_MusicDisk> createState() => _MusicDiskState();
}

class _MusicDiskState extends State<_MusicDisk>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Container(
        width: 44.rW,
        height: 44.rW,
        padding: EdgeInsets.all(10.rR),
        decoration: BoxDecoration(
          gradient: const SweepGradient(
            colors: [Color(0xFF333333), Color(0xFF111111), Color(0xFF333333)],
          ),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFF222222), width: 8.rR),
        ),
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF444444),
            shape: BoxShape.circle,
          ),
          child: Icon(Remix.music_fill, size: 12.rSp, color: Colors.white70),
        ),
      ),
    );
  }
}
